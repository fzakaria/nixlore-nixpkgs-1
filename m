From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] mlv-app: 1.14 -> 1.15
Date: Tue, 22 Apr 2025 03:15:12 +0000
Message-ID: <400723.patch.9848dca6688b@nixpkgs.nixlore.dev>
In-Reply-To: <400723@nixpkgs.nixlore.dev>
References: <400723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400723/commits/9848dca6688b2562c6be0d3fe5c89e5594e73755
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mlv-app/aarch64-flags.patch | 13 -------------
 pkgs/applications/video/mlv-app/default.nix         | 11 +++--------
 2 files changed, 3 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/applications/video/mlv-app/aarch64-flags.patch

diff --git a/pkgs/applications/video/mlv-app/aarch64-flags.patch b/pkgs/applications/video/mlv-app/aarch64-flags.patch
deleted file mode 100644
index 4d26bfdd39d0..000000000000
--- a/pkgs/applications/video/mlv-app/aarch64-flags.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/platform/qt/MLVApp.pro b/platform/qt/MLVApp.pro
-index ebdc552..3e37573 100644
---- a/platform/qt/MLVApp.pro
-+++ b/platform/qt/MLVApp.pro
-@@ -120,7 +120,7 @@ win32{
-
- # Linux
- linux-g++*{
--    QMAKE_CFLAGS += -O3 -fopenmp -msse4.1 -mssse3 -msse3 -msse2 -msse -std=c99 -ftree-vectorize
-+    QMAKE_CFLAGS += -O3 -fopenmp -std=c99 -ftree-vectorize
-     QMAKE_CXXFLAGS += -fopenmp -std=c++11 -ftree-vectorize
-     LIBS += -lgomp
- }
diff --git a/pkgs/applications/video/mlv-app/default.nix b/pkgs/applications/video/mlv-app/default.nix
index d008e08f3d2b..4d1ae328e125 100644
--- a/pkgs/applications/video/mlv-app/default.nix
+++ b/pkgs/applications/video/mlv-app/default.nix
@@ -10,20 +10,15 @@
 
 mkDerivation rec {
   pname = "mlv-app";
-  version = "1.14";
+  version = "1.15";
 
   src = fetchFromGitHub {
     owner = "ilia3101";
     repo = "MLV-App";
     rev = "QTv${version}";
-    sha256 = "sha256-RfZXHmWSjZBxNFwQ/bzHppsLS0LauURIdnkAzxAIBcU=";
+    sha256 = "sha256-boYnIGDowV4yRxdE98U5ngeAwqi5HTRDFh5gVwW/kN8=";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isAarch64 [
-    # remove optimization flags with x86 only instruction sets
-    ./aarch64-flags.patch
-  ];
-
   installPhase = ''
     runHook preInstall
     install -Dm555 -t $out/bin                mlvapp
@@ -59,7 +54,7 @@ mkDerivation rec {
     homepage = "https://mlv.app";
     license = licenses.gpl3;
     maintainers = [ ];
-    platforms = platforms.linux;
+    platforms = [ "x86_64-linux" ];
     mainProgram = "mlvapp";
   };
 }
