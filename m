From: "Alexey Naidyonov" <alexey.naidyonov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] stylelint-lsp: fix script launch issue on macOS
Date: Wed, 16 Oct 2024 06:23:19 +0000
Message-ID: <348969.patch.77db8699b9f8@nixpkgs.nixlore.dev>
In-Reply-To: <348969@nixpkgs.nixlore.dev>
References: <348969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348969/commits/77db8699b9f8952efd94016b366fc716ba0915fe
X-GitHub-Login: growler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A leading space before the shebang doesn't affect script execution
when run from the shell or via exec on Linux. However, on macOS,
it results in an ENOEXEC (File format error) when using exec.
This fix removes the space to ensure stylelint-lsp can be launched
from nixvim on macOS without errors.
---
 pkgs/by-name/st/stylelint-lsp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stylelint-lsp/package.nix b/pkgs/by-name/st/stylelint-lsp/package.nix
index 2bf7195d83c9..d784dcf4c4cb 100644
--- a/pkgs/by-name/st/stylelint-lsp/package.nix
+++ b/pkgs/by-name/st/stylelint-lsp/package.nix
@@ -41,9 +41,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     mkdir -p $out/{bin,lib/${finalAttrs.pname}}
     mv {dist,node_modules} $out/lib/${finalAttrs.pname}
-    echo "
-      #!${lib.getExe bash}
-      ${lib.getExe nodejs} $out/lib/${finalAttrs.pname}/dist/index.js \$@
+    echo "\
+    #!${lib.getExe bash}
+    ${lib.getExe nodejs} $out/lib/${finalAttrs.pname}/dist/index.js \$@
     " > $out/bin/stylelint-lsp
     chmod +x $out/bin/stylelint-lsp
 
