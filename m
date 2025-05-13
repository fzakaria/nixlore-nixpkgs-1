From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] supercollider: build with Wayland support
Date: Tue, 13 May 2025 05:10:21 +0000
Message-ID: <406662.patch.e2614edb8150@nixpkgs.nixlore.dev>
In-Reply-To: <406662@nixpkgs.nixlore.dev>
References: <406662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406662/commits/e2614edb8150e4880af7312b3df9d54a2d96fc02
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supercollider/package.nix | 30 ++++++++++++++---------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/su/supercollider/package.nix b/pkgs/by-name/su/supercollider/package.nix
index 486b053b0902..e7a762b589d9 100644
--- a/pkgs/by-name/su/supercollider/package.nix
+++ b/pkgs/by-name/su/supercollider/package.nix
@@ -15,6 +15,7 @@
   libXt,
   qtbase,
   qttools,
+  qtwayland,
   qtwebengine,
   readline,
   qtwebsockets,
@@ -53,18 +54,23 @@ mkDerivation rec {
     qttools
   ] ++ lib.optionals useSCEL [ emacs ];
 
-  buildInputs = [
-    gcc
-    libjack2
-    libsndfile
-    fftw
-    curl
-    libXt
-    qtbase
-    qtwebengine
-    qtwebsockets
-    readline
-  ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) alsa-lib;
+  buildInputs =
+    [
+      gcc
+      libjack2
+      libsndfile
+      fftw
+      curl
+      libXt
+      qtbase
+      qtwebengine
+      qtwebsockets
+      readline
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      alsa-lib
+      qtwayland
+    ];
 
   hardeningDisable = [ "stackprotector" ];
 
