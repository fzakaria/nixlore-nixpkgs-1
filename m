From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] {apulse, libpressureaudio}: migrate to by-name
Date: Fri, 04 Oct 2024 01:06:05 +0000
Message-ID: <346288.patch.19ac548f23ae@nixpkgs.nixlore.dev>
In-Reply-To: <346288@nixpkgs.nixlore.dev>
References: <346288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346288/commits/19ac548f23ae3de94cac45fc5dc3474882b7caf9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apulse/package.nix           | 34 ++++++++
 pkgs/by-name/li/libpressureaudio/package.nix | 82 ++++++++++++++++++++
 pkgs/misc/apulse/default.nix                 | 34 --------
 pkgs/misc/apulse/pressureaudio.nix           | 82 --------------------
 pkgs/top-level/all-packages.nix              |  4 -
 5 files changed, 116 insertions(+), 120 deletions(-)
 create mode 100644 pkgs/by-name/ap/apulse/package.nix
 create mode 100644 pkgs/by-name/li/libpressureaudio/package.nix
 delete mode 100644 pkgs/misc/apulse/default.nix
 delete mode 100644 pkgs/misc/apulse/pressureaudio.nix

diff --git a/pkgs/by-name/ap/apulse/package.nix b/pkgs/by-name/ap/apulse/package.nix
new file mode 100644
index 000000000000..00b53851b829
--- /dev/null
+++ b/pkgs/by-name/ap/apulse/package.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchFromGitHub, alsa-lib, cmake, pkg-config, glib
+, tracingSupport ? true, logToStderr ? true }:
+
+let oz = x: if x then "1" else "0"; in
+
+stdenv.mkDerivation rec {
+  pname = "apulse";
+  version = "0.1.13";
+
+  src = fetchFromGitHub {
+    owner = "i-rinat";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1p6fh6ah5v3qz7dxhcsixx38bxg44ypbim4m03bxk3ls5i9xslmn";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  buildInputs = [ alsa-lib glib ];
+
+  cmakeFlags = [
+    "-DWITH_TRACE=${oz tracingSupport}"
+    "-DLOG_TO_STDERR=${oz logToStderr}"
+  ];
+
+  meta = with lib; {
+    description = "PulseAudio emulation for ALSA";
+    homepage = "https://github.com/i-rinat/apulse";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.jagajaga ];
+    mainProgram = "apulse";
+  };
+}
diff --git a/pkgs/by-name/li/libpressureaudio/package.nix b/pkgs/by-name/li/libpressureaudio/package.nix
new file mode 100644
index 000000000000..638334f44a5d
--- /dev/null
+++ b/pkgs/by-name/li/libpressureaudio/package.nix
@@ -0,0 +1,82 @@
+{ stdenv, apulse, libpulseaudio, pkg-config, intltool }:
+
+stdenv.mkDerivation {
+  pname = "libpressureaudio";
+  version = apulse.version;
+
+  src = libpulseaudio.src;
+
+  nativeBuildInputs = [ pkg-config intltool ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    echo "Copying libraries from apulse."
+    mkdir -p $out/lib
+    ls ${apulse}/lib/apulse $out/lib
+    cp -a ${apulse}/lib/apulse/* $out/lib/
+
+    echo "Copying headers from pulseaudio."
+    mkdir -p $out/include/pulse
+    cp -a src/pulse/*.h $out/include/pulse
+
+    echo "Generating custom pkgconfig definitions."
+    mkdir -p $out/lib/pkgconfig
+    for a in libpulse.pc libpulse-simple.pc libpulse-mainloop-glib.pc ; do
+        cat > $out/lib/pkgconfig/$a << EOF
+    prefix=$out
+    libdir=$out/lib
+    includedir=$out/include
+
+    EOF
+    done
+
+    cat >> $out/lib/pkgconfig/libpulse.pc << EOF
+    Name: libpulse
+    Description: PulseAudio Client Interface
+    Version: ${libpulseaudio.version}-rebootstrapped
+    Libs: -L$out/lib -lpulse
+    Cflags: -I$out/include -D_REENTRANT
+    EOF
+
+    cat >> $out/lib/pkgconfig/libpulse-simple.pc << EOF
+    Name: libpulse-simple
+    Description: PulseAudio Simplified Synchronous Client Interface
+    Version: ${libpulseaudio.version}-rebootstrapped
+    Libs: -L$out/lib -lpulse-simple
+    Cflags: -I$out/include -D_REENTRANT
+    Requires: libpulse
+    EOF
+
+    cat >> $out/lib/pkgconfig/libpulse-mainloop-glib.pc << EOF
+    Name: libpulse-mainloop-glib
+    Description: PulseAudio GLib 2.0 Main Loop Wrapper
+    Version: ${libpulseaudio.version}-rebootstrapped
+    Libs: -L$out/lib -lpulse-mainloop-glib
+    Cflags: -I$out/include -D_REENTRANT
+    Requires: libpulse glib-2.0
+    EOF
+  '';
+
+  meta = apulse.meta // {
+    description = "libpulse without any sound daemons over pure ALSA";
+    longDescription = ''
+      apulse (${apulse.meta.homepage}) implements most of libpulse
+      API over pure ALSA in 5% LOC of the original PulseAudio.
+
+      But apulse is made to be used as a wrapper that substitutes its
+      replacement libs into LD_LIBRARY_PATH. The problem with that is
+      that you still have to link against the original libpulse.
+
+      pressureaudio (http://git.r-36.net/pressureaudio/) wraps apulse
+      with everything you need to replace libpulse completely.
+
+      This derivation is a reimplementation of pressureaudio in pure
+      nix.
+
+      You can simply override libpulse with this and most
+      packages would just work.
+    '';
+  };
+}
diff --git a/pkgs/misc/apulse/default.nix b/pkgs/misc/apulse/default.nix
deleted file mode 100644
index 00b53851b829..000000000000
--- a/pkgs/misc/apulse/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, alsa-lib, cmake, pkg-config, glib
-, tracingSupport ? true, logToStderr ? true }:
-
-let oz = x: if x then "1" else "0"; in
-
-stdenv.mkDerivation rec {
-  pname = "apulse";
-  version = "0.1.13";
-
-  src = fetchFromGitHub {
-    owner = "i-rinat";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "1p6fh6ah5v3qz7dxhcsixx38bxg44ypbim4m03bxk3ls5i9xslmn";
-  };
-
-  nativeBuildInputs = [ cmake pkg-config ];
-
-  buildInputs = [ alsa-lib glib ];
-
-  cmakeFlags = [
-    "-DWITH_TRACE=${oz tracingSupport}"
-    "-DLOG_TO_STDERR=${oz logToStderr}"
-  ];
-
-  meta = with lib; {
-    description = "PulseAudio emulation for ALSA";
-    homepage = "https://github.com/i-rinat/apulse";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.jagajaga ];
-    mainProgram = "apulse";
-  };
-}
diff --git a/pkgs/misc/apulse/pressureaudio.nix b/pkgs/misc/apulse/pressureaudio.nix
deleted file mode 100644
index 638334f44a5d..000000000000
--- a/pkgs/misc/apulse/pressureaudio.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{ stdenv, apulse, libpulseaudio, pkg-config, intltool }:
-
-stdenv.mkDerivation {
-  pname = "libpressureaudio";
-  version = apulse.version;
-
-  src = libpulseaudio.src;
-
-  nativeBuildInputs = [ pkg-config intltool ];
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    echo "Copying libraries from apulse."
-    mkdir -p $out/lib
-    ls ${apulse}/lib/apulse $out/lib
-    cp -a ${apulse}/lib/apulse/* $out/lib/
-
-    echo "Copying headers from pulseaudio."
-    mkdir -p $out/include/pulse
-    cp -a src/pulse/*.h $out/include/pulse
-
-    echo "Generating custom pkgconfig definitions."
-    mkdir -p $out/lib/pkgconfig
-    for a in libpulse.pc libpulse-simple.pc libpulse-mainloop-glib.pc ; do
-        cat > $out/lib/pkgconfig/$a << EOF
-    prefix=$out
-    libdir=$out/lib
-    includedir=$out/include
-
-    EOF
-    done
-
-    cat >> $out/lib/pkgconfig/libpulse.pc << EOF
-    Name: libpulse
-    Description: PulseAudio Client Interface
-    Version: ${libpulseaudio.version}-rebootstrapped
-    Libs: -L$out/lib -lpulse
-    Cflags: -I$out/include -D_REENTRANT
-    EOF
-
-    cat >> $out/lib/pkgconfig/libpulse-simple.pc << EOF
-    Name: libpulse-simple
-    Description: PulseAudio Simplified Synchronous Client Interface
-    Version: ${libpulseaudio.version}-rebootstrapped
-    Libs: -L$out/lib -lpulse-simple
-    Cflags: -I$out/include -D_REENTRANT
-    Requires: libpulse
-    EOF
-
-    cat >> $out/lib/pkgconfig/libpulse-mainloop-glib.pc << EOF
-    Name: libpulse-mainloop-glib
-    Description: PulseAudio GLib 2.0 Main Loop Wrapper
-    Version: ${libpulseaudio.version}-rebootstrapped
-    Libs: -L$out/lib -lpulse-mainloop-glib
-    Cflags: -I$out/include -D_REENTRANT
-    Requires: libpulse glib-2.0
-    EOF
-  '';
-
-  meta = apulse.meta // {
-    description = "libpulse without any sound daemons over pure ALSA";
-    longDescription = ''
-      apulse (${apulse.meta.homepage}) implements most of libpulse
-      API over pure ALSA in 5% LOC of the original PulseAudio.
-
-      But apulse is made to be used as a wrapper that substitutes its
-      replacement libs into LD_LIBRARY_PATH. The problem with that is
-      that you still have to link against the original libpulse.
-
-      pressureaudio (http://git.r-36.net/pressureaudio/) wraps apulse
-      with everything you need to replace libpulse completely.
-
-      This derivation is a reimplementation of pressureaudio in pure
-      nix.
-
-      You can simply override libpulse with this and most
-      packages would just work.
-    '';
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c77d940eb55a..4276f44fbbe9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24905,10 +24905,6 @@ with pkgs;
     libOnly = true;
   };
 
-  apulse = callPackage ../misc/apulse { };
-
-  libpressureaudio = callPackage ../misc/apulse/pressureaudio.nix { };
-
   libcardiacarrest = callPackage ../misc/libcardiacarrest { };
 
   pulseeffects-legacy = callPackage ../applications/audio/pulseeffects-legacy { };
