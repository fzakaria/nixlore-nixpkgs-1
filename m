From: "Matt Schreiber" <tomeon@dogea.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/users-groups: make `linger` trinary with `null` meaning "no action"
Date: Mon, 16 Oct 2023 04:06:03 +0000
Message-ID: <261319.patch.a480037e9914@nixpkgs.nixlore.dev>
In-Reply-To: <261319@nixpkgs.nixlore.dev>
References: <261319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261319/commits/a480037e9914f770184fcfab7c0345cc4fca9438
X-GitHub-Login: tomeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/update-users-groups.pl | 4 ++--
 nixos/modules/config/users-groups.nix       | 5 ++++-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index bd3c0e2db2e3..873a1007760a 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -237,7 +237,7 @@ foreach my $u (@{$spec->{users}}) {
         # When `mutableUsers` is in effect, only apply the specified lingering
         # setting when creating the user account.
         if ($spec->{mutableUsers}) {
-            dry_print("warning: not applying", "warning: would not apply", "lingering setting of mutable user '$name'");
+            dry_print("warning: not applying", "warning: would not apply", "lingering setting of mutable user '$name'") if defined $u->{linger};
             delete $u->{linger};
         }
     } else {
@@ -408,7 +408,7 @@ foreach my $u (values %usersOut) {
         push @subGids, $value;
     }
 
-    push @{$u->{linger} ? \@enableLinger : \@disableLinger}, $name if exists $u->{linger};
+    push @{$u->{linger} ? \@enableLinger : \@disableLinger}, $name if defined $u->{linger};
 }
 
 updateFile("/etc/subuid", join("\n", @subUids) . "\n");
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index a0290be387d8..850f37dbe6b2 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -455,7 +455,7 @@ let
         };
 
         linger = mkOption {
-          type = types.bool;
+          type = types.nullOr types.bool;
           default = false;
           description = ''
             Whether to enable lingering for this user. If true, systemd user
@@ -465,6 +465,9 @@ let
 
             If false, user units will not be started until the user logs in, and
             may be stopped on logout depending on the settings in `logind.conf`.
+
+            If null, no change will be made to the user's current lingering
+            configuration.
           '';
         };
       };
