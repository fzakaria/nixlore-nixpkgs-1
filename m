From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] prometheus-cpp: 1.1.0 -> 1.3.0
Date: Sun, 08 Dec 2024 19:38:29 +0000
Message-ID: <363342.patch.73b7d880f14c@nixpkgs.nixlore.dev>
In-Reply-To: <363342@nixpkgs.nixlore.dev>
References: <363342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363342/commits/73b7d880f14c87a54ad49f25cf41c218163b1c68
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And stop overriding the generated pkg-config file.
---
 pkgs/by-name/pr/prometheus-cpp/package.nix     | 18 +++++++++---------
 .../pr/prometheus-cpp/prometheus-cpp.pc.in     | 10 ----------
 2 files changed, 9 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/by-name/pr/prometheus-cpp/prometheus-cpp.pc.in

diff --git a/pkgs/by-name/pr/prometheus-cpp/package.nix b/pkgs/by-name/pr/prometheus-cpp/package.nix
index 748217863f3b..2a0f4a88c5ea 100644
--- a/pkgs/by-name/pr/prometheus-cpp/package.nix
+++ b/pkgs/by-name/pr/prometheus-cpp/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  pkg-config,
   civetweb,
   curl,
   gbenchmark,
@@ -12,16 +13,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "prometheus-cpp";
-  version = "1.1.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "jupp0r";
     repo = "prometheus-cpp";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-qx6oBxd0YrUyFq+7ArnKBqOwrl5X8RS9nErhRDUJ7+8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XQ8N+affKVqn/hrMHWg0eN+0Op6m9ZdVNNAW0GpDAng=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
   buildInputs = [
     curl
     gbenchmark
@@ -33,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
+    "-DOVERRIDE_CXX_STANDARD_FLAGS=OFF"
     "-DUSE_THIRDPARTY_LIBRARIES=OFF"
   ];
 
@@ -41,11 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  postInstall = ''
-    mkdir -p $dev/lib/pkgconfig
-    substituteAll ${./prometheus-cpp.pc.in} $dev/lib/pkgconfig/prometheus-cpp.pc
-  '';
-
   meta = {
     description = "Prometheus Client Library for Modern C++";
     homepage = "https://github.com/jupp0r/prometheus-cpp";
diff --git a/pkgs/by-name/pr/prometheus-cpp/prometheus-cpp.pc.in b/pkgs/by-name/pr/prometheus-cpp/prometheus-cpp.pc.in
deleted file mode 100644
index c373f4153b55..000000000000
--- a/pkgs/by-name/pr/prometheus-cpp/prometheus-cpp.pc.in
+++ /dev/null
@@ -1,10 +0,0 @@
-prefix=@out@
-includedir=${prefix}/include
-libdir=${prefix}/lib
-
-Name: prometheus-cpp
-Description: Prometheus Client Library for Modern C++
-URL: https://github.com/jupp0r/prometheus-cpp
-Version: @version@
-Cflags: -isystem${includedir}
-Libs: -Wl,-rpath,${libdir} -L${libdir} -lprometheus-cpp-core -lprometheus-cpp-pull -lprometheus-cpp-push
