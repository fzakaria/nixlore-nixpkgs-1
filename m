From: "naturecodevoid" <44983869+naturecodevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.kivy: 2.1.0 -> 2.3.0
Date: Sat, 30 Mar 2024 05:15:04 +0000
Message-ID: <300169.patch.d3103adafb16@nixpkgs.nixlore.dev>
In-Reply-To: <300169@nixpkgs.nixlore.dev>
References: <300169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300169/commits/d3103adafb16ea3d4c6cdada4f8789d227492d7b
X-GitHub-Login: amsam0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kivy/default.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
index d9b8e23fe416..95d2081eeef3 100644
--- a/pkgs/development/python-modules/kivy/default.nix
+++ b/pkgs/development/python-modules/kivy/default.nix
@@ -6,29 +6,20 @@
 , Accelerate, ApplicationServices, AVFoundation, libcxx
 , withGstreamer ? true
 , gst_all_1
-, pillow, requests, pygments
+, pillow, requests, pygments, packaging
 }:
 
 buildPythonPackage rec {
   pname = "kivy";
-  version = "2.1.0";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "kivy";
     repo = "kivy";
     rev = version;
-    hash = "sha256-k9LIiLtlHY6H1xfVylI/Xbm7R6pCpC5UHe8GWnCwEGA=";
+    hash = "sha256-QJ490vjpEj/JSE9OzSvDpkCruaTFdlThUHIEAMm0BZ4";
   };
 
-  patches = [
-    # Fixes incompatible function pointer conversion errors with clang 16.
-    # https://github.com/kivy/kivy/pull/8415
-    (fetchpatch {
-      url = "https://github.com/kivy/kivy/commit/a0ec8ff79fcbc1b82391132a89c8fc21ef1c5c55.patch";
-      hash = "sha256-2Kpkx75uWPiEiEqkOxBKl3HENKUGVHbQV4haeI5Gl3A=";
-    })
-  ];
-
   nativeBuildInputs = [
     pkg-config
     cython
@@ -61,6 +52,7 @@ buildPythonPackage rec {
     pillow
     pygments
     requests
+    packaging
   ];
 
   KIVY_NO_CONFIG = 1;
