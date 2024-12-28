From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] stylelint-lsp: remove with lib;
Date: Sat, 28 Dec 2024 18:29:52 +0000
Message-ID: <368883.patch.1117daac14a9@nixpkgs.nixlore.dev>
In-Reply-To: <368883@nixpkgs.nixlore.dev>
References: <368883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368883/commits/1117daac14a947f2f1df4cfccd3fd20ae1c2d9b0
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stylelint-lsp/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stylelint-lsp/package.nix b/pkgs/by-name/st/stylelint-lsp/package.nix
index 1cd0340220f4..adc2cbeeb58b 100644
--- a/pkgs/by-name/st/stylelint-lsp/package.nix
+++ b/pkgs/by-name/st/stylelint-lsp/package.nix
@@ -49,12 +49,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "A stylelint Language Server";
     homepage = "https://github.com/bmatcuk/stylelint-lsp";
-    license = licenses.mit;
-    maintainers = with maintainers; [ gepbird ];
+    license = lib.licenses.mit;
     mainProgram = "stylelint-lsp";
-    platforms = platforms.unix;
+    maintainers = with lib.maintainers; [
+      gepbird
+    ];
+    platforms = lib.platforms.unix;
   };
 })
