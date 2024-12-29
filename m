From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] brscan3: init at 0.2.13-1
Date: Sun, 29 Dec 2024 14:25:11 +0000
Message-ID: <369139.patch.0ee6e867abf6@nixpkgs.nixlore.dev>
In-Reply-To: <369139@nixpkgs.nixlore.dev>
References: <369139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369139/commits/0ee6e867abf6fc949de8fb72f0073288608d63a5
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brscan3/fopen_wrapper.c | 24 +++++++
 pkgs/by-name/br/brscan3/package.nix     | 96 +++++++++++++++++++++++++
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/br/brscan3/fopen_wrapper.c
 create mode 100644 pkgs/by-name/br/brscan3/package.nix

diff --git a/pkgs/by-name/br/brscan3/fopen_wrapper.c b/pkgs/by-name/br/brscan3/fopen_wrapper.c
new file mode 100644
index 000000000000..f6a801e5ed2b
--- /dev/null
+++ b/pkgs/by-name/br/brscan3/fopen_wrapper.c
@@ -0,0 +1,24 @@
+#include <assert.h>
+#include <limits.h>
+#include <stdio.h>
+#include <string.h>
+
+FILE *fopen_wrapped(const char *restrict path,
+                    const char *restrict const mode) {
+  static const char ORIGINAL_DIR[] = "/usr/local/Brother/sane/";
+  static const char REAL_DIR[] = OUT "/local/Brother/sane/";
+  char buffer[PATH_MAX];
+
+  if (strstr(path, ORIGINAL_DIR) == path) {
+    const char *const relpath = path + sizeof ORIGINAL_DIR - 1;
+    const size_t relpath_size = strlen(relpath) + 1;
+    assert(sizeof REAL_DIR - 1 + relpath_size < PATH_MAX);
+
+    memcpy(buffer, REAL_DIR, sizeof REAL_DIR - 1);
+    memcpy(buffer + sizeof REAL_DIR - 1, relpath, relpath_size);
+
+    path = buffer;
+  }
+
+  return fopen(path, mode);
+}
diff --git a/pkgs/by-name/br/brscan3/package.nix b/pkgs/by-name/br/brscan3/package.nix
new file mode 100644
index 000000000000..f8901867fece
--- /dev/null
+++ b/pkgs/by-name/br/brscan3/package.nix
@@ -0,0 +1,96 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  dpkg,
+  patchelfUnstable, # unstable is needed for --rename-dynamic-symbols support
+  libusb-compat-0_1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "brscan3";
+  version = "0.2.13-1";
+  src =
+    let
+      system = stdenv.hostPlatform.system;
+    in
+    {
+      "i686-linux" = fetchurl {
+        url = "https://download.brother.com/welcome/dlf006641/${finalAttrs.pname}-${finalAttrs.version}.i386.deb";
+        hash = "sha256-rQZmXKwyA1iT9hTZMF2r9zFFr0VPGutri3x/onAP4uY=";
+      };
+      "x86_64-linux" = fetchurl {
+        url = "https://download.brother.com/welcome/dlf006642/${finalAttrs.pname}-${finalAttrs.version}.amd64.deb";
+        hash = "sha256-RGrfUxvzkDKJLpUEzjS3v4ieD4YowHMs67O4P6+zJ7g=";
+      };
+    }
+    ."${system}" or (throw "unsupported system ${system}");
+
+  nativeBuildInputs = [
+    dpkg
+    patchelfUnstable
+  ];
+  buildInputs = [ libusb-compat-0_1 ];
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    RESOURCES_PATH=local/Brother/sane
+    mkdir -p $out/$RESOURCES_PATH
+    cp -rp usr/$RESOURCES_PATH/* $out/$RESOURCES_PATH
+
+    mkdir -p $out/bin
+    ln -s ../$RESOURCES_PATH/brsaneconfig3 $out/bin/brsaneconfig3
+
+    LIB_DIR=usr/lib${lib.optionalString stdenv.is64bit "64"}
+    install -D $LIB_DIR/libbrscandec3.so.1.0.0 \
+      $out/lib/libbrscandec3.so.1.0.0
+    ln -s -T libbrscandec3.so.1.0.0 $out/lib/libbrscandec3.so
+    ln -s -T libbrscandec3.so.1.0.0 $out/lib/libbrscandec3.so.1
+
+    install -D $LIB_DIR/sane/libsane-brother3.so.1.0.7 \
+      $out/lib/sane/libsane-brother3.so.1.0.7
+    ln -s -T libsane-brother3.so.1.0.7 $out/lib/sane/libsane-brother3.so
+    ln -s -T libsane-brother3.so.1.0.7 $out/lib/sane/libsane-brother3.so.1
+
+    $CC -O3 -DOUT=\"$out\" -fPIC -shared \
+      ${./fopen_wrapper.c} -o libfopen_wrapper.so
+    install -D libfopen_wrapper.so $out/libexec/libfopen_wrapper.so
+
+    mkdir -p $out/etc/sane.d
+    echo "brother3" > $out/etc/sane.d/dll.conf
+
+    runHook postInstall
+  '';
+
+  fixupPhase = ''
+    runHook preFixup
+
+    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+      $out/local/Brother/sane/brsaneconfig3
+
+    patchelf --set-rpath $out/lib:${libusb-compat-0_1}/lib \
+      $out/lib/sane/libsane-brother3.so.1.0.7
+
+    echo 'fopen fopen_wrapped' > name-map
+    patchelf \
+      --add-needed $out/libexec/libfopen_wrapper.so \
+      --rename-dynamic-symbols name-map \
+      $out/lib/sane/libsane-brother3.so.1.0.7
+
+    runHook postFixup
+  '';
+
+  meta = {
+    description = "Brother brscan3 sane backend driver";
+    homepage = "http://www.brother.com";
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.brotherEula;
+    maintainers = [ lib.maintainers.marcin-serwin ];
+  };
+})
