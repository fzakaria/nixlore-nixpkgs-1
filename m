From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] libpressureaudio: rewrite
Date: Fri, 04 Oct 2024 01:06:09 +0000
Message-ID: <346288.patch.8ff89b79f067@nixpkgs.nixlore.dev>
In-Reply-To: <346288@nixpkgs.nixlore.dev>
References: <346288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346288/commits/8ff89b79f067f9313c2b7ce8867153bf801ad852
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libpulse-mainloop-glib-template.pc        |  10 ++
 .../libpulse-simple-template.pc               |  10 ++
 .../li/libpressureaudio/libpulse-template.pc  |   9 ++
 pkgs/by-name/li/libpressureaudio/package.nix  | 103 +++++++-----------
 4 files changed, 67 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/li/libpressureaudio/libpulse-mainloop-glib-template.pc
 create mode 100644 pkgs/by-name/li/libpressureaudio/libpulse-simple-template.pc
 create mode 100644 pkgs/by-name/li/libpressureaudio/libpulse-template.pc

diff --git a/pkgs/by-name/li/libpressureaudio/libpulse-mainloop-glib-template.pc b/pkgs/by-name/li/libpressureaudio/libpulse-mainloop-glib-template.pc
new file mode 100644
index 000000000000..5ff1247fdffd
--- /dev/null
+++ b/pkgs/by-name/li/libpressureaudio/libpulse-mainloop-glib-template.pc
@@ -0,0 +1,10 @@
+prefix=@out@
+libdir=@out@/lib
+includedir=@out@/include
+
+Name: libpulse-mainloop-glib
+Description: PulseAudio GLib 2.0 Main Loop Wrapper
+Version: @version@-rebootstrapped
+Libs: -L@out@/lib -lpulse-mainloop-glib
+Cflags: -I@out@/include -D_REENTRANT
+Requires: libpulse glib-2.0
diff --git a/pkgs/by-name/li/libpressureaudio/libpulse-simple-template.pc b/pkgs/by-name/li/libpressureaudio/libpulse-simple-template.pc
new file mode 100644
index 000000000000..99c674f8051c
--- /dev/null
+++ b/pkgs/by-name/li/libpressureaudio/libpulse-simple-template.pc
@@ -0,0 +1,10 @@
+prefix=@out@
+libdir=@out@/lib
+includedir=@out@/include
+
+Name: libpulse-simple
+Description: PulseAudio Simplified Synchronous Client Interface
+Version: @version@-rebootstrapped
+Libs: -L@out@/lib -lpulse-simple
+Cflags: -I@out@/include -D_REENTRANT
+Requires: libpulse
diff --git a/pkgs/by-name/li/libpressureaudio/libpulse-template.pc b/pkgs/by-name/li/libpressureaudio/libpulse-template.pc
new file mode 100644
index 000000000000..27289f3e3782
--- /dev/null
+++ b/pkgs/by-name/li/libpressureaudio/libpulse-template.pc
@@ -0,0 +1,9 @@
+prefix=@out@
+libdir=@out@/lib
+includedir=@out@/include
+
+Name: libpulse
+Description: PulseAudio Client Interface
+Version: @version@-rebootstrapped
+Libs: -L@out@/lib -lpulse
+Cflags: -I@out@/include -D_REENTRANT
diff --git a/pkgs/by-name/li/libpressureaudio/package.nix b/pkgs/by-name/li/libpressureaudio/package.nix
index 638334f44a5d..257c482d407a 100644
--- a/pkgs/by-name/li/libpressureaudio/package.nix
+++ b/pkgs/by-name/li/libpressureaudio/package.nix
@@ -1,82 +1,55 @@
-{ stdenv, apulse, libpulseaudio, pkg-config, intltool }:
+{
+  apulse,
+  libpulseaudio,
+  symlinkJoin,
+}:
 
-stdenv.mkDerivation {
-  pname = "libpressureaudio";
-  version = apulse.version;
+symlinkJoin {
+  name = "libpressureaudio-${apulse.version}-nixpkgs";
 
-  src = libpulseaudio.src;
+  paths = [ apulse ];
 
-  nativeBuildInputs = [ pkg-config intltool ];
+  postBuild = ''
+    pushd $out/lib
+    mv apulse/* .
+    rmdir apulse
+    popd
 
-  dontConfigure = true;
-  dontBuild = true;
+    mkdir -p $out/include/
+    pushd $out/include/
+    tar xvf ${libpulseaudio.src} --wildcards "*/src/pulse/*.h" --strip-components 2
+    popd
 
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
     mkdir -p $out/lib/pkgconfig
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
+    pushd $out/lib/pkgconfig
+    install -Dm644 ${./libpulse-mainloop-glib-template.pc} ./libpulse-mainloop-glib.pc
+    version=${apulse.version} substituteAllInPlace ./libpulse-mainloop-glib.pc
+    install -Dm644 ${./libpulse-simple-template.pc} ./libpulse-simple.pc
+    version=${apulse.version} substituteAllInPlace ./libpulse-simple.pc
+    install -Dm644 ${./libpulse-template.pc} ./libpulse.pc
+    version=${apulse.version} substituteAllInPlace ./libpulse.pc
+    popd
   '';
 
-  meta = apulse.meta // {
+  meta = {
+    homepage = "http://r-36.net/scm/pressureaudio/file/README.md.html";
     description = "libpulse without any sound daemons over pure ALSA";
     longDescription = ''
-      apulse (${apulse.meta.homepage}) implements most of libpulse
-      API over pure ALSA in 5% LOC of the original PulseAudio.
+      apulse implements most of libpulse API over pure ALSA in 5% LOC of the
+      original PulseAudio.
 
-      But apulse is made to be used as a wrapper that substitutes its
-      replacement libs into LD_LIBRARY_PATH. The problem with that is
-      that you still have to link against the original libpulse.
+      However, apulse is meant to be used as a wrapper that updates the
+      LD_LIBRARY_PATH environment environment variable, still requiring to link
+      against the original libpulse.
 
-      pressureaudio (http://git.r-36.net/pressureaudio/) wraps apulse
-      with everything you need to replace libpulse completely.
+      pressureaudio is a wrapper that joins apulse and pulseaudio headers plus
+      custom pkgconfig files so that it replaces libpulse completely.
 
-      This derivation is a reimplementation of pressureaudio in pure
-      nix.
+      In Nixpkgs, libpressureaudio is (re)implemented using Nixpkgs machinery.
 
-      You can simply override libpulse with this and most
-      packages would just work.
+      You can simply override libpulse with this and most packages would just
+      work.
     '';
+    inherit (apulse.meta) license maintainers platforms;
   };
 }
