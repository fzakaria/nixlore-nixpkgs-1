From: "Alexey Naidyonov" <alexey.naidyonov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stylelint-lsp: fix script launch issue on macOS
Date: Wed, 16 Oct 2024 19:37:45 +0000
Message-ID: <349120.patch.dc55dab2ae3d@nixpkgs.nixlore.dev>
In-Reply-To: <349120@nixpkgs.nixlore.dev>
References: <349120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349120/commits/dc55dab2ae3daa16df7bfc143760006922c0a65e
X-GitHub-Login: growler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A leading space before the shebang doesn't affect script execution when run from the shell or via exec on Linux.
However, on macOS, it results in an ENOEXEC (File format error) when using exec.
This fix removes the space to ensure stylelint-lsp can be launched from nixvim on macOS without errors.

Thanks to @gepbird for suggesting the proper fix.
---
 pkgs/by-name/st/stylelint-lsp/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/st/stylelint-lsp/package.nix b/pkgs/by-name/st/stylelint-lsp/package.nix
index 2bf7195d83c9..1a2c67b3f49a 100644
--- a/pkgs/by-name/st/stylelint-lsp/package.nix
+++ b/pkgs/by-name/st/stylelint-lsp/package.nix
@@ -1,5 +1,4 @@
 {
-  bash,
   fetchFromGitHub,
   lib,
   nodejs,
@@ -18,8 +17,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-mzhY6MKkXb1jFYZvs/VkGipBjBfUY3GukICb9qVQI80=";
   };
 
-  nativeBuildInputs = [
+  buildInputs = [
     nodejs
+  ];
+
+  nativeBuildInputs = [
     pnpm_9.configHook
   ];
 
@@ -41,11 +43,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     mkdir -p $out/{bin,lib/${finalAttrs.pname}}
     mv {dist,node_modules} $out/lib/${finalAttrs.pname}
-    echo "
-      #!${lib.getExe bash}
-      ${lib.getExe nodejs} $out/lib/${finalAttrs.pname}/dist/index.js \$@
-    " > $out/bin/stylelint-lsp
-    chmod +x $out/bin/stylelint-lsp
+    chmod a+x $out/lib/${finalAttrs.pname}/dist/index.js
+    ln -s $out/lib/${finalAttrs.pname}/dist/index.js $out/bin/stylelint-lsp
 
     runHook postInstall
   '';
