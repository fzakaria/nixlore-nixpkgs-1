From: "Matt Schreiber" <tomeon@dogea.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] nixos/users-groups: handle loginctl lingering in update-users-groups.pl
Date: Mon, 16 Oct 2023 04:06:02 +0000
Message-ID: <261319.patch.aefbbd485c17@nixpkgs.nixlore.dev>
In-Reply-To: <261319@nixpkgs.nixlore.dev>
References: <261319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261319/commits/aefbbd485c1730e1f37fbc75e6e4ece78c25baeb
X-GitHub-Login: tomeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in order to respect `users.mutableUsers = true` by only enabling or
disabling lingering when creating a given user account, otherwise
leaving the existing lingering configuration untouched.
---
 nixos/modules/config/update-users-groups.pl | 38 ++++++++++++++++++++-
 nixos/modules/config/users-groups.nix       | 16 ++++-----
 2 files changed, 45 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index 0d192ae04073..bd3c0e2db2e3 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -13,6 +13,8 @@ my $uidMap = -e $uidMapFile ? decode_json(read_file($uidMapFile)) : {};
 my $gidMapFile = "/var/lib/nixos/gid-map";
 my $gidMap = -e $gidMapFile ? decode_json(read_file($gidMapFile)) : {};
 
+my $systemd = "@systemd@";
+
 my $is_dry = ($ENV{'NIXOS_ACTION'} // "") eq "dry-activate";
 GetOptions("dry-activate" => \$is_dry);
 make_path("/var/lib/nixos", { mode => 0755 }) unless $is_dry;
@@ -91,6 +93,18 @@ sub allocUid {
     return allocId(\%uidsUsed, \%uidsPrevUsed, $min, $max, $delta, sub { my ($uid) = @_; getpwuid($uid) });
 }
 
+sub disableLinger {
+    return unless scalar @_;
+    dry_print("disabling", "would disable", "lingering for user(s) '$_'") foreach @_;
+    system("${systemd}/bin/loginctl", "disable-linger", @_) unless $is_dry;
+}
+
+sub enableLinger {
+    return unless scalar @_;
+    dry_print("enabling", "would enable", "lingering for user(s) '$_'") foreach @_;
+    system("${systemd}/bin/loginctl", "enable-linger", @_) unless $is_dry;
+}
+
 # Read the declared users/groups
 my $spec = decode_json(read_file($ARGV[0]));
 
@@ -219,6 +233,13 @@ foreach my $u (@{$spec->{users}}) {
             dry_print("warning: not applying", "warning: would not apply", "UID change of user ‘$name’ ($existing->{uid} -> $u->{uid}) in /etc/passwd");
             $u->{uid} = $existing->{uid};
         }
+
+        # When `mutableUsers` is in effect, only apply the specified lingering
+        # setting when creating the user account.
+        if ($spec->{mutableUsers}) {
+            dry_print("warning: not applying", "warning: would not apply", "lingering setting of mutable user '$name'");
+            delete $u->{linger};
+        }
     } else {
         $u->{uid} = allocUid($name, $u->{isSystemUser}) if !defined $u->{uid};
 
@@ -267,17 +288,26 @@ foreach my $u (@{$spec->{users}}) {
 # Update the persistent list of declarative users.
 updateFile($declUsersFile, join(" ", sort(keys %usersOut)));
 
-# Merge in the existing /etc/passwd.
+# Merge in the existing /etc/passwd and gather the names of users whose
+# lingering should be disabled.
+my @disableLingerRemoved;
 foreach my $name (keys %usersCur) {
     my $u = $usersCur{$name};
     next if defined $usersOut{$name};
     if (!$spec->{mutableUsers} || defined $declUsers{$name}) {
         dry_print("removing user", "would remove user", "‘$name’");
+        push @disableLingerRemoved, $name;
     } else {
         $usersOut{$name} = $u;
     }
 }
 
+# Remove these lingering settings before updating the user DB, as otherwise
+# `loginctl disable-linger my-deleted-user` is liable to complain "Failed to
+# look up user my-deleted-user: No such process" and fail to remove
+# /var/lib/systemd/linger/my-deleted-user.
+disableLinger(@disableLingerRemoved);
+
 # Rewrite /etc/passwd. FIXME: acquire lock.
 @lines = map { join(":", $_->{name}, $_->{fakePassword}, $_->{uid}, $_->{gid}, $_->{description}, $_->{home}, $_->{shell}) . "\n" }
     (sort { $a->{uid} <=> $b->{uid} } (values %usersOut));
@@ -347,6 +377,8 @@ sub allocSubUid {
 
 my @subGids;
 my @subUids;
+my @disableLinger;
+my @enableLinger;
 foreach my $u (values %usersOut) {
     my $name = $u->{name};
 
@@ -375,8 +407,12 @@ foreach my $u (values %usersOut) {
         push @subUids, $value;
         push @subGids, $value;
     }
+
+    push @{$u->{linger} ? \@enableLinger : \@disableLinger}, $name if exists $u->{linger};
 }
 
 updateFile("/etc/subuid", join("\n", @subUids) . "\n");
 updateFile("/etc/subgid", join("\n", @subGids) . "\n");
 updateFile($subUidMapFile, to_json($subUidMap) . "\n");
+disableLinger(@disableLinger);
+enableLinger(@enableLinger);
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 636ff2655a65..a0290be387d8 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -649,6 +649,7 @@ let
           initialPassword
           initialHashedPassword
           expires
+          linger
           ;
         shell = utils.toShellPath u.shell;
       }) (filterAttrs (_: u: u.enable) cfg.users);
@@ -877,17 +878,16 @@ in
         if !config.systemd.sysusers.enable then
           {
             supportsDryActivation = true;
-            text = ''
+            text = let
+              updateUsersGroups = pkgs.runCommand "update-users-groups.pl" {} ''
+                substitute ${./update-users-groups.pl} $out --subst-var-by systemd ${config.systemd.package}
+                chmod +x $out
+              '';
+            in ''
               install -m 0700 -d /root
               install -m 0755 -d /home
 
-              ${
-                pkgs.perl.withPackages (p: [
-                  p.FileSlurp
-                  p.JSON
-                ])
-              }/bin/perl \
-              -w ${./update-users-groups.pl} ${spec}
+              ${pkgs.perl.withPackages (p: [ p.FileSlurp p.JSON ])}/bin/perl -w ${updateUsersGroups} ${spec}
             '';
           }
         else
