From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] waveforms: init at 3.23.4
Date: Sat, 29 Mar 2025 09:12:19 +0000
Message-ID: <394237.patch.ac781c8e6f7e@nixpkgs.nixlore.dev>
In-Reply-To: <394237@nixpkgs.nixlore.dev>
References: <394237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394237/commits/ac781c8e6f7e5fd1396b6f32ddd020b402b36f16
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waveforms/package.nix   | 128 ++++++++++++++++++++++++
 pkgs/by-name/wa/waveforms/rewrite-usr.c |  36 +++++++
 2 files changed, 164 insertions(+)
 create mode 100644 pkgs/by-name/wa/waveforms/package.nix
 create mode 100644 pkgs/by-name/wa/waveforms/rewrite-usr.c

diff --git a/pkgs/by-name/wa/waveforms/package.nix b/pkgs/by-name/wa/waveforms/package.nix
new file mode 100644
index 000000000000..08ef62c698ae
--- /dev/null
+++ b/pkgs/by-name/wa/waveforms/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  stdenv,
+  runtimeShell,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  qt5,
+  xdg-utils,
+  shared-mime-info,
+  adept2-runtime,
+}:
+
+let
+
+  version = "3.23.4";
+
+  sources = {
+    x86_64-linux = {
+      url = "https://files.digilent.com/Software/Waveforms2015/${version}/digilent.waveforms_${version}_amd64.deb";
+      hash = "sha256-qJsZQAoy0gqtgjwbX8mZunIjnHUdRFohncOQiEBOZ1k=";
+    };
+    i686-linux = {
+      url = "https://files.digilent.com/Software/Waveforms2015/${version}/digilent.waveforms_${version}_i386.deb";
+      hash = "sha256-2djCeAEmTbKkhAShjFYlXUlUtHn/Ao5A4R52j5QEtvs=";
+    };
+    aarch64-linux = {
+      url = "https://files.digilent.com/Software/Waveforms2015/${version}/digilent.waveforms_${version}_arm64.deb";
+      hash = "sha256-rKJ+M5Dj8JlFNCjWTZlzCxojvDfveb662zYLAgGiGQc=";
+    };
+    armv7l-linux = {
+      url = "https://files.digilent.com/Software/Waveforms2015/${version}/digilent.waveforms_${version}_armhf.deb";
+      hash = "sha256-YgG2//mmQW1AH9ylWrxfBa3u35iqu+qdIzsok+XxF24=";
+    };
+  };
+
+  srcInfo = lib.systems.${stdenv.targetPlatform.system};
+
+  rewriteUsr = "rewrite-usr" + stdenv.targetPlatform.extensions.sharedLibrary;
+
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported platform: ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "waveforms";
+  inherit version;
+
+  src = fetchurl {
+    url = source.url;
+    hash = source.hash;
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    qt5.wrapQtAppsHook
+    shared-mime-info
+  ];
+
+  buildInputs = [
+    adept2-runtime
+    qt5.qtbase
+    qt5.qtscript
+    qt5.qtmultimedia
+    qt5.qtserialport
+  ];
+
+  runtimeDependencies = [ adept2-runtime ];
+
+  unpackCmd = "dpkg -x $curSrc out";
+
+  preFixup = ''
+    qtWrapperArgs+=(--set LD_PRELOAD $out/lib/${rewriteUsr})
+    qtWrapperArgs+=(--prefix PATH : $out/libexec:$out/bin)
+    qtWrapperArgs+=(--set DIGILENT_ADEPT_CONF ${adept2-runtime}/etc/digilent-adept.conf)
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CC -Wall -std=c99 -O3 -fPIC -ldl -shared \
+        -DDRV_DIR=\"$out\" \
+        -o ${rewriteUsr} ${./rewrite-usr.c}
+
+    cat > xdg-open <<EOF
+    #!${runtimeShell}
+    if [ "\$1" = "file:///usr/share/digilent/waveforms/" ]; then
+        shift
+        exec ${xdg-utils}/bin/xdg-open "file://$out/share/digilent/waveforms"
+    else
+        exec ${xdg-utils}/bin/xdg-open "\$@"
+    fi
+    EOF
+    chmod +x xdg-open
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share $out/libexec
+    rm -r usr/share/lintian
+    cp -a usr/* $out/
+    mv $out/share/digilent/waveforms/doc $out/bin/
+    cp -a ${rewriteUsr} $out/lib/
+    cp -a xdg-open $out/libexec/
+    substituteInPlace $out/share/applications/digilent.waveforms.desktop \
+        --replace /usr/bin $out/bin \
+        --replace /usr/share $out/share
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Digilent Waveforms";
+    homepage = "https://store.digilentinc.com/digilent-waveforms/";
+    downloadPage = "https://mautic.digilentinc.com/waveforms-download";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      liff
+      phodina
+    ];
+    mainProgram = "waveforms";
+  };
+})
diff --git a/pkgs/by-name/wa/waveforms/rewrite-usr.c b/pkgs/by-name/wa/waveforms/rewrite-usr.c
new file mode 100644
index 000000000000..a20a4f93395b
--- /dev/null
+++ b/pkgs/by-name/wa/waveforms/rewrite-usr.c
@@ -0,0 +1,36 @@
+#define _GNU_SOURCE
+#include <dirent.h>
+#include <dlfcn.h>
+#include <stdio.h>
+#include <string.h>
+
+FILE *fopen(const char *restrict pathname, const char *restrict mode) {
+  FILE *(*fopen_real)(const char *restrict pathname,
+                      const char *restrict mode) = dlsym(RTLD_NEXT, "fopen");
+
+  if (strncmp(pathname, "/usr/", 5) == 0) {
+    char buf[1024];
+    if (snprintf(buf, sizeof(buf), "%s%s", DRV_DIR, pathname + 4) >= sizeof(buf)) {
+      // Path too long
+      return NULL;
+    }
+    return fopen_real(buf, mode);
+  }
+
+  return fopen_real(pathname, mode);
+}
+
+DIR *opendir(const char *name) {
+  DIR *(*opendir_real)(const char *name) = dlsym(RTLD_NEXT, "opendir");
+
+  if (strncmp(name, "/usr/", 5) == 0) {
+    char buf[1024];
+    if (snprintf(buf, sizeof(buf), "%s%s", DRV_DIR, name + 4) >= sizeof(buf)) {
+      // Path too long
+      return NULL;
+    }
+    return opendir_real(buf);
+  }
+
+  return opendir_real(name);
+}
