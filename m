From: "MyGitHubBlueberry" <MyGitHubBlueberry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fix wrong pywal packaged; swww prebuilt
Date: Sat, 18 May 2024 14:49:22 +0000
Message-ID: <312684.patch.e6c24d5c7a9e@nixpkgs.nixlore.dev>
In-Reply-To: <312684@nixpkgs.nixlore.dev>
References: <312684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312684/commits/e6c24d5c7a9eff87cd89d5bc024381b9525abdde
X-GitHub-Login: MyGitHubBlueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywal16/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pywal16/default.nix b/pkgs/development/python-modules/pywal16/default.nix
index 54c2fd1db9f3..9d0df711e8b2 100644
--- a/pkgs/development/python-modules/pywal16/default.nix
+++ b/pkgs/development/python-modules/pywal16/default.nix
@@ -7,28 +7,28 @@
   python3,
   fetchPypi,
   imagemagick,
-  feh,
+  swww, #feh
   ...
 }:
 
 python3.pkgs.buildPythonPackage rec {
-  pname = "pywal";
-  version = "3.3.0";
+  pname = "pywal16";
+  version = "3.5.3";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1drha9kshidw908k7h3gd9ws2bl64ms7bjcsa83pwb3hqa9bkspg";
+    sha256 = "sha256-Jr4yJqbFVqQHoOgKIWyEM4b7sacFIEvhxakcS5ozM+I=";
   };
 
   patches = [
-    ./feh.patch
+    # ./feh.patch
     ./convert.patch
   ];
 
+    # substituteInPlace pywal/wallpaper.py --subst-var-by feh "${feh}/bin/feh"
   postPatch = ''
     substituteInPlace pywal/backends/wal.py --subst-var-by convert "${imagemagick}/bin/convert"
-    substituteInPlace pywal/wallpaper.py --subst-var-by feh "${feh}/bin/feh"
   '';
 
   preCheck = ''
