From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.opencv-python[-headless]: mark as broken on x86_64-darwin
Date: Wed, 09 Apr 2025 08:15:31 +0000
Message-ID: <397302.patch.6d239206b0ed@nixpkgs.nixlore.dev>
In-Reply-To: <397302@nixpkgs.nixlore.dev>
References: <397302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397302/commits/6d239206b0edcac250f91503c880529185a786cb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opencv-python-headless/default.nix       | 6 ++++++
 pkgs/development/python-modules/opencv-python/default.nix   | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/opencv-python-headless/default.nix b/pkgs/development/python-modules/opencv-python-headless/default.nix
index 7a379d39b879..6f64a46e076e 100644
--- a/pkgs/development/python-modules/opencv-python-headless/default.nix
+++ b/pkgs/development/python-modules/opencv-python-headless/default.nix
@@ -10,5 +10,11 @@ mkPythonMetaPackage {
   optional-dependencies = opencv4.optional-dependencies or { };
   meta = {
     inherit (opencv4.meta) description homepage;
+    badPlatforms = [
+      # ImportError: dlopen(/nix/store/rlkm45snzxvqfvpxwk7bfi5x1df89i63-opencv-4.11.0/lib/python3.12/site-packages/cv2/python-3.12/cv2.cpython-312-darwin.so, 0x0002): Symbol not found: __ZTINSt3__117bad_function_callE
+      #   Referenced from: <FFAD12B0-6FC6-3AD9-A5E3-75865D785E79> /nix/store/rlkm45snzxvqfvpxwk7bfi5x1df89i63-opencv-4.11.0/lib/libopencv_imgcodecs.4.11.0.dylib
+      #   Expected in:     <F0AC1571-049A-3F10-BA96-5C6AD56E68C0> /System/Library/Frameworks/AppKit.framework/Versions/C/AppKit
+      "x86_64-darwin"
+    ];
   };
 }
diff --git a/pkgs/development/python-modules/opencv-python/default.nix b/pkgs/development/python-modules/opencv-python/default.nix
index ee875421a96c..7f4a09f63ce6 100644
--- a/pkgs/development/python-modules/opencv-python/default.nix
+++ b/pkgs/development/python-modules/opencv-python/default.nix
@@ -10,5 +10,11 @@ mkPythonMetaPackage {
   optional-dependencies = opencv4.optional-dependencies or { };
   meta = {
     inherit (opencv4.meta) description homepage;
+    badPlatforms = [
+      # ImportError: dlopen(/nix/store/rlkm45snzxvqfvpxwk7bfi5x1df89i63-opencv-4.11.0/lib/python3.12/site-packages/cv2/python-3.12/cv2.cpython-312-darwin.so, 0x0002): Symbol not found: __ZTINSt3__117bad_function_callE
+      #   Referenced from: <FFAD12B0-6FC6-3AD9-A5E3-75865D785E79> /nix/store/rlkm45snzxvqfvpxwk7bfi5x1df89i63-opencv-4.11.0/lib/libopencv_imgcodecs.4.11.0.dylib
+      #   Expected in:     <F0AC1571-049A-3F10-BA96-5C6AD56E68C0> /System/Library/Frameworks/AppKit.framework/Versions/C/AppKit
+      "x86_64-darwin"
+    ];
   };
 }
