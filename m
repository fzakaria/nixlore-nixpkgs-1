From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] backgroundremover: fix build, remove with lib in meta
Date: Thu, 06 Mar 2025 14:01:59 +0000
Message-ID: <387604.patch.3bd16814b01d@nixpkgs.nixlore.dev>
In-Reply-To: <387604@nixpkgs.nixlore.dev>
References: <387604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387604/commits/3bd16814b01d7ab805201a7f0ee7c7f960988067
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ba/backgroundremover/package.nix | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ba/backgroundremover/package.nix b/pkgs/by-name/ba/backgroundremover/package.nix
index a39448c661fb..1b963d940c7d 100644
--- a/pkgs/by-name/ba/backgroundremover/package.nix
+++ b/pkgs/by-name/ba/backgroundremover/package.nix
@@ -14,6 +14,10 @@ let
     version = "0.2.9";
     pyproject = true;
 
+    build-system = [
+      p.setuptools
+    ];
+
     src = fetchFromGitHub {
       owner = "nadermx";
       repo = "backgroundremover";
@@ -29,21 +33,21 @@ let
     '';
 
     postPatch = ''
+      rm -rf *dist
       substituteInPlace backgroundremover/bg.py backgroundremover/u2net/detect.py \
         --replace-fail 'os.path.expanduser(os.path.join("~", ".u2net", model_name + ".pth"))' "os.path.join(\"$models\", model_name + \".pth\")"
-    '';
 
-    nativeBuildInputs = [
-      p.setuptools
-      p.wheel
-    ];
+      substituteInPlace backgroundremover/bg.py \
+        --replace-fail 'import moviepy.editor' 'import moviepy'
+    '';
 
     pythonRelaxDeps = [
       "pillow"
       "torchvision"
+      "moviepy"
     ];
 
-    propagatedBuildInputs = [
+    dependencies = [
       p.certifi
       p.charset-normalizer
       p.ffmpeg-python
@@ -95,13 +99,13 @@ let
 
     doCheck = false; # no tests
 
-    meta = with lib; {
+    meta = {
       mainProgram = "backgroundremover";
       description = "Command line tool to remove background from image and video, made by nadermx to power";
       homepage = "https://BackgroundRemoverAI.com";
       downloadPage = "https://github.com/nadermx/backgroundremover/releases";
-      license = licenses.mit;
-      maintainers = [ maintainers.lucasew ];
+      license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.lucasew ];
     };
   };
 in
