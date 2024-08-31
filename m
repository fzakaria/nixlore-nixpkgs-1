From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/foot: document [main] section via freeformType
Date: Sat, 31 Aug 2024 14:27:01 +0000
Message-ID: <338636.patch.7cbc24f88d86@nixpkgs.nixlore.dev>
In-Reply-To: <338636@nixpkgs.nixlore.dev>
References: <338636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338636/commits/7cbc24f88d8607784208b0adb99b373431ffc8bf
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/foot/default.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
index fe9391eea605..9a533f428953 100644
--- a/nixos/modules/programs/foot/default.nix
+++ b/nixos/modules/programs/foot/default.nix
@@ -35,13 +35,29 @@ in
     package = lib.mkPackageOption pkgs "foot" { };
 
     settings = lib.mkOption {
-      inherit (settingsFormat) type;
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+
+        options = {
+          main = lib.mkOption {
+            type = settingsFormat.type.nestedTypes.elemType;
+            default = { };
+            description = ''
+              Main configuration section (global section). All options that
+              could occur outside any section in {manpage}`foot.ini(5)` need to
+              be placed in this section.
+            '';
+          };
+        };
+      };
+
       default = { };
-      description = ''
-        Configuration for foot terminal emulator. Further information can be found in {command}`man 5 foot.ini`.
 
-        Global configuration has to be written under the [main] section.
+      description = ''
+        Configuration for foot terminal emulator. Further information can be
+        found in {manpage}`foot.ini(5)`.
       '';
+
       example = {
         main.font = "FreeMono:size=12";
         scrollback.lines = 100000;
