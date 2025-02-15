From: "adamjhf" <git@freeth.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] add versionCheckHook
Date: Sat, 15 Feb 2025 22:41:51 +0000
Message-ID: <382426.patch.9cd477490867@nixpkgs.nixlore.dev>
In-Reply-To: <382426@nixpkgs.nixlore.dev>
References: <382426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382426/commits/9cd47749086722dfcd5c499a31810943277c260b
X-GitHub-Login: adamjhf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss_4/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
index ba95c12a9576..9c4128a4df5a 100644
--- a/pkgs/by-name/ta/tailwindcss_4/package.nix
+++ b/pkgs/by-name/ta/tailwindcss_4/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  runCommand,
+  versionCheckHook,
   autoPatchelfHook,
   makeWrapper,
   tailwindcss_4,
@@ -59,18 +59,20 @@ stdenv.mkDerivation {
     }
   '';
 
-  passthru.tests.helptext = runCommand "tailwindcss-test-helptext" { } ''
-    ${tailwindcss_4}/bin/tailwindcss --help > $out
-  '';
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/tailwindcss";
+  versionCheckProgramArg = "--help";
+
   passthru.updateScript = ./update.sh;
 
-  meta = with lib; {
+  meta = {
     description = "Command-line tool for the CSS framework with composable CSS classes, standalone v4 CLI";
     homepage = "https://tailwindcss.com/blog/tailwindcss-v4";
-    license = licenses.mit;
-    sourceProvenance = [ sourceTypes.binaryNativeCode ];
-    maintainers = [ maintainers.adamjhf ];
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = [ lib.maintainers.adamjhf ];
     mainProgram = "tailwindcss";
-    platforms = platforms.darwin ++ platforms.linux;
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
   };
 }
