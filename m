From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libfakeXinerama: move to by-name
Date: Sat, 19 Apr 2025 03:41:09 +0000
Message-ID: <399942.patch.c39b8aeb3c25@nixpkgs.nixlore.dev>
In-Reply-To: <399942@nixpkgs.nixlore.dev>
References: <399942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399942/commits/c39b8aeb3c250e43f0d8393fdb79d82487df0786
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfakeXinerama/package.nix | 49 +++++++++++++++++++++
 pkgs/tools/X11/xpra/libfakeXinerama.nix     | 49 ---------------------
 pkgs/top-level/all-packages.nix             |  1 -
 3 files changed, 49 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/li/libfakeXinerama/package.nix
 delete mode 100644 pkgs/tools/X11/xpra/libfakeXinerama.nix

diff --git a/pkgs/by-name/li/libfakeXinerama/package.nix b/pkgs/by-name/li/libfakeXinerama/package.nix
new file mode 100644
index 000000000000..51f16727c4ec
--- /dev/null
+++ b/pkgs/by-name/li/libfakeXinerama/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libX11,
+  libXinerama,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libfakeXinerama";
+  version = "0.1.0";
+
+  src = fetchurl {
+    url = "https://www.xpra.org/src/libfakeXinerama-${finalAttrs.version}.tar.bz2";
+    sha256 = "0gxb8jska2anbb3c1m8asbglgnwylgdr44x9lr8yh91hjxsqadkx";
+  };
+
+  buildInputs = [
+    libX11
+    libXinerama
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CC -O2 -Wall fakeXinerama.c -fPIC -o libfakeXinerama.so.1.0 -shared
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 libfakeXinerama.so.1.0 -t "$out/lib"
+    ln -s libfakeXinerama.so.1.0 "$out/lib/libXinerama.so.1.0"
+    ln -s libXinerama.so.1.0 "$out/lib/libXinerama.so.1"
+    ln -s libXinerama.so.1 "$out/lib/libXinerama.so"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "http://xpra.org/";
+    description = "fakeXinerama for Xpra";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.nickcao ];
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/tools/X11/xpra/libfakeXinerama.nix b/pkgs/tools/X11/xpra/libfakeXinerama.nix
deleted file mode 100644
index 51f16727c4ec..000000000000
--- a/pkgs/tools/X11/xpra/libfakeXinerama.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libX11,
-  libXinerama,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libfakeXinerama";
-  version = "0.1.0";
-
-  src = fetchurl {
-    url = "https://www.xpra.org/src/libfakeXinerama-${finalAttrs.version}.tar.bz2";
-    sha256 = "0gxb8jska2anbb3c1m8asbglgnwylgdr44x9lr8yh91hjxsqadkx";
-  };
-
-  buildInputs = [
-    libX11
-    libXinerama
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    $CC -O2 -Wall fakeXinerama.c -fPIC -o libfakeXinerama.so.1.0 -shared
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm555 libfakeXinerama.so.1.0 -t "$out/lib"
-    ln -s libfakeXinerama.so.1.0 "$out/lib/libXinerama.so.1.0"
-    ln -s libXinerama.so.1.0 "$out/lib/libXinerama.so.1"
-    ln -s libXinerama.so.1 "$out/lib/libXinerama.so"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "http://xpra.org/";
-    description = "fakeXinerama for Xpra";
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.nickcao ];
-    license = lib.licenses.mit;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a48a2772667..f2abd37ee859 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16819,7 +16819,6 @@ with pkgs;
   libxpdf = callPackage ../applications/misc/xpdf/libxpdf.nix { };
 
   xpra = callPackage ../tools/X11/xpra { };
-  libfakeXinerama = callPackage ../tools/X11/xpra/libfakeXinerama.nix { };
 
   xmp = callPackage ../applications/audio/xmp {
     inherit (darwin.apple_sdk.frameworks) AudioUnit CoreAudio;
