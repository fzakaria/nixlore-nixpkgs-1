From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] vscode-extensions.sumneko.lua: 3.7.3 -> 3.14.0
Date: Sat, 26 Apr 2025 21:42:35 +0000
Message-ID: <402141.patch.ce55441da90c@nixpkgs.nixlore.dev>
In-Reply-To: <402141@nixpkgs.nixlore.dev>
References: <402141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402141/commits/ce55441da90c0516333c69de5c3a2c90c11018e8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/sumneko.lua/default.nix      |  9 ++++++---
 .../extensions/sumneko.lua/remove-chmod.patch      | 14 --------------
 2 files changed, 6 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/applications/editors/vscode/extensions/sumneko.lua/remove-chmod.patch

diff --git a/pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix b/pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix
index 3f27cb681fe0..74335cb55a40 100644
--- a/pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix
@@ -8,13 +8,16 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "lua";
     publisher = "sumneko";
-    version = "3.7.3";
-    hash = "sha256-JsZrCeT843QvQkebyOVlO9MI2xbEQI8xX0DrPacfGrM=";
+    version = "3.14.0";
+    hash = "sha256-auXQudzWRbq/cXMpFkheqHhJMu7XwacdsaZYAkv1pQs=";
   };
 
   # Running chmod in runtime will lock up extension
   # indefinitely if the binary is in nix store.
-  patches = [ ./remove-chmod.patch ];
+  postPatch = ''
+    substituteInPlace client/out/src/languageserver.js \
+      --replace-fail 'await fs.promises.chmod(command, "777");' ""
+  '';
 
   postInstall = ''
     ln -sf ${lua-language-server}/bin/lua-language-server \
diff --git a/pkgs/applications/editors/vscode/extensions/sumneko.lua/remove-chmod.patch b/pkgs/applications/editors/vscode/extensions/sumneko.lua/remove-chmod.patch
deleted file mode 100644
index bce7a6dae146..000000000000
--- a/pkgs/applications/editors/vscode/extensions/sumneko.lua/remove-chmod.patch
+++ /dev/null
@@ -1,14 +0,0 @@
---- a/client/out/languageserver.js
-+++ b/client/out/languageserver.js
-@@ -164,11 +164,9 @@ class LuaClient extends vscode_1.Disposable {
-                     break;
-                 case "linux":
-                     command = this.context.asAbsolutePath(path.join("server", binDir ? binDir : "bin-Linux", "lua-language-server"));
--                    yield fs.promises.chmod(command, "777");
-                     break;
-                 case "darwin":
-                     command = this.context.asAbsolutePath(path.join("server", binDir ? binDir : "bin-macOS", "lua-language-server"));
--                    yield fs.promises.chmod(command, "777");
-                     break;
-                 default:
-                     throw new Error(`Unsupported operating system "${platform}"!`);
