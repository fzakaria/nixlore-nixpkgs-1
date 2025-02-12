From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dump1090-fa: rename, add alias, new maintainer and `meta.mainProgram`
Date: Wed, 12 Feb 2025 07:07:30 +0000
Message-ID: <381375.patch.cc93e4f438d0@nixpkgs.nixlore.dev>
In-Reply-To: <381375@nixpkgs.nixlore.dev>
References: <381375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381375/commits/cc93e4f438d01bc3428b15205ca6db306358d329
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dump1090-fa/package.nix | 70 +++++++++++++++++++++++++
 pkgs/by-name/du/dump1090/package.nix    | 66 -----------------------
 pkgs/top-level/aliases.nix              |  1 +
 3 files changed, 71 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/du/dump1090-fa/package.nix
 delete mode 100644 pkgs/by-name/du/dump1090/package.nix

diff --git a/pkgs/by-name/du/dump1090-fa/package.nix b/pkgs/by-name/du/dump1090-fa/package.nix
new file mode 100644
index 000000000000..f3a946a9a034
--- /dev/null
+++ b/pkgs/by-name/du/dump1090-fa/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  pkg-config,
+  hackrf,
+  libbladeRF,
+  libusb1,
+  limesuite,
+  ncurses,
+  rtl-sdr,
+  soapysdr-with-plugins,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dump1090";
+  version = "10.0.1";
+
+  src = fetchFromGitHub {
+    owner = "flightaware";
+    repo = "dump1090";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-un2AK5RNkdQSWNbgbrn5K4eZXQdDOgUEzkcoLUVZ+sY=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    hackrf
+    libbladeRF
+    libusb1
+    ncurses
+    rtl-sdr
+    soapysdr-with-plugins
+  ] ++ lib.optional stdenv.hostPlatform.isLinux limesuite;
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-implicit-function-declaration -Wno-int-conversion -Wno-unknown-warning-option";
+
+  buildFlags = [
+    "DUMP1090_VERSION=${finalAttrs.version}"
+    "showconfig"
+    "dump1090"
+    "view1090"
+  ];
+
+  doCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share
+    cp -v dump1090 view1090 $out/bin
+    cp -vr public_html $out/share/dump1090
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Simple Mode S decoder for RTLSDR devices";
+    homepage = "https://github.com/flightaware/dump1090";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      earldouglas
+      aciceri
+    ];
+    mainProgram = "dump1090";
+  };
+})
diff --git a/pkgs/by-name/du/dump1090/package.nix b/pkgs/by-name/du/dump1090/package.nix
deleted file mode 100644
index f5617b57a5ef..000000000000
--- a/pkgs/by-name/du/dump1090/package.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  pkg-config,
-  hackrf,
-  libbladeRF,
-  libusb1,
-  limesuite,
-  ncurses,
-  rtl-sdr,
-  soapysdr-with-plugins,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dump1090";
-  version = "10.0.1";
-
-  src = fetchFromGitHub {
-    owner = "flightaware";
-    repo = "dump1090";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-un2AK5RNkdQSWNbgbrn5K4eZXQdDOgUEzkcoLUVZ+sY=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    hackrf
-    libbladeRF
-    libusb1
-    ncurses
-    rtl-sdr
-    soapysdr-with-plugins
-  ] ++ lib.optional stdenv.hostPlatform.isLinux limesuite;
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-implicit-function-declaration -Wno-int-conversion -Wno-unknown-warning-option";
-
-  buildFlags = [
-    "DUMP1090_VERSION=${finalAttrs.version}"
-    "showconfig"
-    "dump1090"
-    "view1090"
-  ];
-
-  doCheck = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share
-    cp -v dump1090 view1090 $out/bin
-    cp -vr public_html $out/share/dump1090
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Simple Mode S decoder for RTLSDR devices";
-    homepage = "https://github.com/flightaware/dump1090";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ earldouglas ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6a7ec7390a53..5a2c3c58ffb5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -536,6 +536,7 @@ mapAliases {
   dtv-scan-tables_linuxtv = dtv-scan-tables; # Added 2023-03-03
   dtv-scan-tables_tvheadend = dtv-scan-tables; # Added 2023-03-03
   du-dust = dust; # Added 2024-01-19
+  dump1090 = dump1090-fa; # Added 2024-02-12
   dwfv = throw "'dwfv' has been removed due to lack of upstream maintenance";
   dylibbundler = throw "'dylibbundler' has been renamed to/replaced by 'macdylibbundler'"; # Converted to throw 2024-10-17
 
