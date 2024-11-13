From: "D3vil0p3r" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guymager: init at 0.8.13
Date: Wed, 13 Nov 2024 08:44:20 +0000
Message-ID: <355620.patch.9d23dec6d6d5@nixpkgs.nixlore.dev>
In-Reply-To: <355620@nixpkgs.nixlore.dev>
References: <355620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355620/commits/9d23dec6d6d5622b7a29e011f6393adc84b8c616
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bceebe8702d0fcf74d4e9cf5295fc4e78c0ea5e8)
---
 pkgs/by-name/gu/guymager/package.nix | 79 ++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/gu/guymager/package.nix

diff --git a/pkgs/by-name/gu/guymager/package.nix b/pkgs/by-name/gu/guymager/package.nix
new file mode 100644
index 000000000000..27700c07f486
--- /dev/null
+++ b/pkgs/by-name/gu/guymager/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libsForQt5,
+  dpkg,
+  parted,
+  udev,
+  libewf-legacy,
+  libbfio,
+  libguytools,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guymager";
+  version = "0.8.13";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/guymager/guymager/LatestSource/guymager-${finalAttrs.version}.tar.gz";
+    hash = "sha256-xDsQ/d6fyfLOr4uXpdoqMljfFrVgQTUu0t2e5opcaRg=";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    dpkg
+    libsForQt5.qmake
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    libsForQt5.qtbase
+    libewf-legacy
+    libbfio
+    libguytools
+    parted
+    udev
+  ];
+
+  postPatch = ''
+    patchShebangs compileinfo.sh
+    substituteInPlace manuals/guymager_body.1 config.cpp \
+      --replace-fail "/etc/guymager/guymager.cfg" "$out/share/guymager/guymager.cfg"
+    substituteInPlace compileinfo.sh \
+      --replace-fail " debian/changelog" "" \
+      --replace-fail "dpkg-parsechangelog" "dpkg-parsechangelog -l changelog"
+    substituteInPlace threadscan.cpp \
+    --replace-fail '/lib,/usr/lib,/usr/lib64,/usr/local/lib' '${
+      builtins.replaceStrings [ ":" ] [ "," ] (
+        lib.makeLibraryPath [
+          udev
+          parted
+        ]
+      )
+    }'
+    substituteInPlace org.freedesktop.guymager.policy guymager.pro main.cpp guymager.cfg \
+      --replace-fail /usr $out
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/{bin,share}
+    make clean
+    rm -rf *.cpp *.h *.pro
+    cp -aR . "$out/share/guymager/"
+    makeWrapper $out/share/guymager/guymager $out/bin/guymager
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Forensic imager for media acquisition";
+    mainProgram = "guymager";
+    homepage = "https://guymager.sourceforge.io";
+    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.gpl2Only;
+  };
+})
