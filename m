From: "Matt Schreiber" <tomeon@dogea.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/users: add diagnostics for disabling lingering of removed users
Date: Mon, 16 Oct 2023 04:06:09 +0000
Message-ID: <261319.patch.94653f5a00b6@nixpkgs.nixlore.dev>
In-Reply-To: <261319@nixpkgs.nixlore.dev>
References: <261319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261319/commits/94653f5a00b66beda9c126476bac9041b6f90f16
X-GitHub-Login: tomeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to distinguish between this and removing lingering for users who have
`{ linger = false; }`.
---
 nixos/modules/config/update-users-groups.pl | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index 61a2dedacb4f..aeb952dabb66 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -137,6 +137,12 @@ if (loginctlSilent("show-session") == 0) {
     };
 }
 
+sub disableLingerRemoved {
+    return unless scalar @_;
+    dry_print("disabling", "would disable", "lingering for removed user(s) '$_'") foreach @_;
+    doDisableLinger(@_) unless $is_dry;
+}
+
 sub disableLinger {
     return unless scalar @_;
     dry_print("disabling", "would disable", "lingering for user(s) '$_'") foreach @_;
@@ -350,7 +356,7 @@ foreach my $name (keys %usersCur) {
 # `loginctl disable-linger my-deleted-user` is liable to complain "Failed to
 # look up user my-deleted-user: No such process" and fail to remove
 # /var/lib/systemd/linger/my-deleted-user.
-disableLinger(@disableLingerRemoved);
+disableLingerRemoved(@disableLingerRemoved);
 
 # Rewrite /etc/passwd. FIXME: acquire lock.
 @lines = map { join(":", $_->{name}, $_->{fakePassword}, $_->{uid}, $_->{gid}, $_->{description}, $_->{home}, $_->{shell}) . "\n" }
