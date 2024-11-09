From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/34] archivebox: modernize
Date: Sat, 09 Nov 2024 20:02:40 +0000
Message-ID: <354836.patch.7fb073b9021a@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/7fb073b9021a6aa58dc4a4141e3ae5e6b27caabd
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archivebox/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/archivebox/package.nix b/pkgs/by-name/ar/archivebox/package.nix
index 5db60abe1494..2792aafbc3cd 100644
--- a/pkgs/by-name/ar/archivebox/package.nix
+++ b/pkgs/by-name/ar/archivebox/package.nix
@@ -11,6 +11,8 @@
   postlight-parser,
   readability-extractor,
   chromium,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 let
@@ -170,6 +172,9 @@ python.pkgs.buildPythonApplication rec {
     ];
   };
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
 
   makeWrapperArgs = [
     "--set USE_NODE True" # used through dependencies, not needed explicitly
@@ -189,14 +194,20 @@ python.pkgs.buildPythonApplication rec {
     )
   ];
 
-  meta = with lib; {
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
     description = "Open source self-hosted web archiving";
     homepage = "https://archivebox.io";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       siraben
       viraptor
+      pyrox0
     ];
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
+    mainProgram = "archivebox";
   };
 }
