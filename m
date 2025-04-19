From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libfakeXinerama: move to by-name
Date: Sat, 19 Apr 2025 04:02:37 +0000
Message-ID: <399944.patch.e80a4c4b15a4@nixpkgs.nixlore.dev>
In-Reply-To: <399944@nixpkgs.nixlore.dev>
References: <399944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399944/commits/e80a4c4b15a483565e82fb8790702eb635c507d3
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfakeXinerama/package.nix | 49 +++++++++++++++++++++
 pkgs/tools/X11/xpra/libfakeXinerama.nix     | 49 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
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
index e02b83ccb7c4..57ff98525525 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16818,12 +16818,10 @@ with pkgs;
 
   libxpdf = callPackage ../applications/misc/xpdf/libxpdf.nix { };
 
-  xpra = callPackage ../tools/X11/xpra { };
   xpraWithNvenc = callPackage ../tools/X11/xpra {
     withNvenc = true;
     nvidia_x11 = linuxPackages.nvidia_x11.override { libsOnly = true; };
   };
-  libfakeXinerama = callPackage ../tools/X11/xpra/libfakeXinerama.nix { };
 
   xmp = callPackage ../applications/audio/xmp {
     inherit (darwin.apple_sdk.frameworks) AudioUnit CoreAudio;
