From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dovecot: remove option modules
Date: Thu, 06 Mar 2025 16:48:41 +0000
Message-ID: <387642.patch.6f9f9833685a@nixpkgs.nixlore.dev>
In-Reply-To: <387642@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642/commits/6f9f9833685a443fa3b12803fd51877a108fd569
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/release-notes/rl-2505.section.md  |  2 ++
 nixos/modules/services/mail/dovecot.nix          | 16 ++++++----------
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 689c52c05c32..fdd829b089a9 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -561,6 +561,8 @@
 
 - In `dovecot` package removed hard coding path to module directory.
 
+- `services.dovecot2.modules` have been removed, now need to use `environment.systemPackages` to load additional Dovecot modules.
+
 - `services.kmonad` now creates a determinate symlink (in `/dev/input/by-id/`) to each of KMonad virtual devices.
 
 - `services.gitea` now supports CAPTCHA usage through the `services.gitea.captcha` variable.
diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 54a0bdf9734f..01b9c278c630 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -274,6 +274,11 @@ in
 {
   imports = [
     (mkRemovedOptionModule [ "services" "dovecot2" "package" ] "")
+    (mkRemovedOptionModule [
+      "services"
+      "dovecot2"
+      "modules"
+    ] "Now need to use `environment.systemPackages` to load additional Dovecot modules")
     (mkRenamedOptionModule
       [ "services" "dovecot2" "sieveScripts" ]
       [ "services" "dovecot2" "sieve" "scripts" ]
@@ -403,15 +408,6 @@ in
         default = true;
       };
 
-    modules = mkOption {
-      type = types.listOf types.package;
-      default = [ ];
-      example = literalExpression "[ pkgs.dovecot_pigeonhole ]";
-      description = ''
-        Load extended modules.
-      '';
-    };
-
     sslCACert = mkOption {
       type = types.nullOr types.str;
       default = null;
@@ -758,7 +754,7 @@ in
         '';
     };
 
-    environment.systemPackages = [ dovecotPkg ] ++ cfg.modules;
+    environment.systemPackages = [ dovecotPkg ];
 
     warnings = warnAboutExtraConfigCollisions;
 
