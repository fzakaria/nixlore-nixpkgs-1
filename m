From: "Antonio" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfid: 0.2.8 -> 0.2.10
Date: Tue, 15 Jul 2025 10:17:22 +0000
Message-ID: <425378.patch.eed9bd2ce2f9@nixpkgs.nixlore.dev>
In-Reply-To: <425378@nixpkgs.nixlore.dev>
References: <425378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425378/commits/eed9bd2ce2f9f3017f1a9ef3e0f9f16eb4e44ce7
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfid/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pd/pdfid/package.nix b/pkgs/by-name/pd/pdfid/package.nix
index 321f7ad9f076..18dfd9bfe582 100644
--- a/pkgs/by-name/pd/pdfid/package.nix
+++ b/pkgs/by-name/pd/pdfid/package.nix
@@ -8,12 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pdfid";
-  version = "0.2.8";
+  version = "0.2.10";
   format = "other";
 
   src = fetchzip {
-    url = "https://didierstevens.com/files/software/pdfid_v0_2_8.zip";
-    hash = "sha256-ZLyhBMF2KMX0c1oCvuSCjEjHTnm2gFhJtasaTD9Q1BI=";
+    url = "https://didierstevens.com/files/software/pdfid_v${
+      builtins.replaceStrings [ "." ] [ "_" ] version
+    }.zip";
+    hash = "sha256-GxQOwIwCVaKEruFO+kxXciOiFcXtBO0vvCwb6683lGU=";
     stripRoot = false;
   };
 
@@ -25,7 +27,8 @@ python3Packages.buildPythonApplication rec {
     runHook preInstall
     mkdir -p $out/{bin,share/pdfid}
     cp -a * $out/share/pdfid/
-    makeBinaryWrapper ${lib.getExe python3} $out/bin/${meta.mainProgram} \
+    makeWrapper ${lib.getExe python3} $out/bin/pdfid \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
       --add-flags "$out/share/pdfid/pdfid.py"
     runHook postInstall
   '';
