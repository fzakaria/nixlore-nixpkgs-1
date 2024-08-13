From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] picard: switch to `pypaBuildHook`
Date: Tue, 13 Aug 2024 18:03:41 +0000
Message-ID: <334446.patch.82c33e4e12f3@nixpkgs.nixlore.dev>
In-Reply-To: <334446@nixpkgs.nixlore.dev>
References: <334446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334446/commits/82c33e4e12f3dc9b762622b6126d3452d1671de5
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index 9969ebe8e3f6..06f5e78968ff 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -21,7 +21,7 @@ pythonPackages.buildPythonApplication rec {
   pname = "picard";
   # nix-update --commit picard --version-regex 'release-(.*)'
   version = "2.12";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "metabrainz";
@@ -30,6 +30,8 @@ pythonPackages.buildPythonApplication rec {
     hash = "sha256-+++NDJzXw4tA5eQd24r+l3UK3YS8Jy1t9WNiEU9sH0Q=";
   };
 
+  build-system = [ pythonPackages.setuptools ];
+
   nativeBuildInputs =
     [
       gettext
@@ -48,7 +50,8 @@ pythonPackages.buildPythonApplication rec {
     qt5.qtwayland
   ] ++ lib.optionals (pyqt5.multimediaEnabled) [ qt5.qtmultimedia.bin ];
 
-  propagatedBuildInputs = with pythonPackages; [
+  dependencies = with pythonPackages; [
+    charset-normalizer
     chromaprint
     discid
     fasteners
