From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gdevelop: don't reuse pname
Date: Fri, 14 Mar 2025 17:38:00 +0000
Message-ID: <389875.patch.7614bd7ea90f@nixpkgs.nixlore.dev>
In-Reply-To: <389875@nixpkgs.nixlore.dev>
References: <389875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389875/commits/7614bd7ea90fcb3df9803420f3fdc4d99b870dba
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdevelop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdevelop/package.nix b/pkgs/by-name/gd/gdevelop/package.nix
index ad750b589e11..8109ecb2a89f 100644
--- a/pkgs/by-name/gd/gdevelop/package.nix
+++ b/pkgs/by-name/gd/gdevelop/package.nix
@@ -19,7 +19,7 @@ let
   appimageContents = appimageTools.extractType2 {
     inherit pname version src;
     postExtract = ''
-      substituteInPlace $out/gdevelop.desktop --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
+      substituteInPlace $out/gdevelop.desktop --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=gdevelop'
     '';
   };
   dontPatchELF = true;
@@ -41,7 +41,7 @@ appimageTools.wrapType2 {
     license = lib.licenses.mit;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ tombert ];
-    mainProgram = pname;
+    mainProgram = "gdevelop";
     platforms = [ "x86_64-linux" ];
   };
 }
