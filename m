From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/graylog: change default package version to 6.0
Date: Sun, 24 Nov 2024 18:25:52 +0000
Message-ID: <358780.patch.36c0d740c6fa@nixpkgs.nixlore.dev>
In-Reply-To: <358780@nixpkgs.nixlore.dev>
References: <358780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358780/commits/36c0d740c6fae16c57136e42991a361e06f67e76
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 ++
 nixos/modules/services/logging/graylog.nix    | 29 ++++++++++++-------
 2 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index fca105e284f4..3945abc0764d 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -299,6 +299,8 @@
 
 - `security.apparmor.policies.<name>.enforce` and `security.apparmor.policies.<name>.enable` were removed.
   Configuring the state of apparmor policies must now be done using `security.apparmor.policies.<name>.state` tristate option.
+- `services.graylog.package` now defaults to `graylog-6_0` as previous default `graylog-5_1` is EOL and therefore removed.
+  Check the migration guides on [5.1→5.2](https://go2docs.graylog.org/5-2/upgrading_graylog/upgrading_to_graylog_5.2.x.htm) and [5.2→6.0](https://go2docs.graylog.org/6-0/upgrading_graylog/upgrading_to_graylog_6.0.x.html) for breaking changes.
 
 - the notmuch vim plugin now lives in a separate output of the `notmuch`
   package. Installing `notmuch` will not bring the notmuch vim package anymore,
diff --git a/nixos/modules/services/logging/graylog.nix b/nixos/modules/services/logging/graylog.nix
index dac7c10aa7da..299fb8b07168 100644
--- a/nixos/modules/services/logging/graylog.nix
+++ b/nixos/modules/services/logging/graylog.nix
@@ -38,17 +38,8 @@ in
 
       enable = lib.mkEnableOption "Graylog, a log management solution";
 
-      package = lib.mkOption {
-        type = lib.types.package;
-        default =
-          if lib.versionOlder config.system.stateVersion "23.05" then pkgs.graylog-3_3 else pkgs.graylog-5_1;
-        defaultText = lib.literalExpression (
-          if lib.versionOlder config.system.stateVersion "23.05" then
-            "pkgs.graylog-3_3"
-          else
-            "pkgs.graylog-5_1"
-        );
-        description = "Graylog package to use.";
+      package = lib.mkPackageOption pkgs "graylog" {
+        example = "graylog-6_0";
       };
 
       user = lib.mkOption {
@@ -139,6 +130,22 @@ in
 
   config = lib.mkIf cfg.enable {
 
+    # Note: when changing the default, make it conditional on
+    # ‘system.stateVersion’ to maintain compatibility with existing
+    # systems!
+    services.graylog.package =
+      let
+        mkThrow = ver: throw "graylog-${ver} was removed, please upgrade your graylog version.";
+        base =
+          if lib.versionAtLeast config.system.stateVersion "25.05" then
+            pkgs.graylog-6_0
+          else if lib.versionAtLeast config.system.stateVersion "23.05" then
+            mkThrow "5_1"
+          else
+            mkThrow "3_3";
+      in
+      lib.mkDefault base;
+
     users.users = lib.mkIf (cfg.user == "graylog") {
       graylog = {
         isSystemUser = true;
