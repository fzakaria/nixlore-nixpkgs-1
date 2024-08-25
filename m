From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yubico-piv-tool: reformat and migrate to pkgs/by-name
Date: Sun, 25 Aug 2024 09:41:04 +0000
Message-ID: <337210.patch.5ca5521799ae@nixpkgs.nixlore.dev>
In-Reply-To: <337210@nixpkgs.nixlore.dev>
References: <337210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337210/commits/5ca5521799aead750e18ef1747ae9ae6314047ea
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yubico-piv-tool/package.nix | 107 ++++++++++++++++++++
 pkgs/tools/misc/yubico-piv-tool/default.nix |  94 -----------------
 pkgs/top-level/all-packages.nix             |   4 -
 3 files changed, 107 insertions(+), 98 deletions(-)
 create mode 100644 pkgs/by-name/yu/yubico-piv-tool/package.nix
 delete mode 100644 pkgs/tools/misc/yubico-piv-tool/default.nix

diff --git a/pkgs/by-name/yu/yubico-piv-tool/package.nix b/pkgs/by-name/yu/yubico-piv-tool/package.nix
new file mode 100644
index 000000000000..1375a66b6582
--- /dev/null
+++ b/pkgs/by-name/yu/yubico-piv-tool/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  check,
+  cmake,
+  darwin,
+  fetchFromGitHub,
+  gengetopt,
+  help2man,
+  nix-update-script,
+  openssl,
+  pcsclite,
+  pkg-config,
+  stdenv,
+  testers,
+  zlib,
+  withApplePCSC ? stdenv.isDarwin,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yubico-piv-tool";
+  version = "2.6.0";
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "Yubico";
+    repo = "yubico-piv-tool";
+    rev = "refs/tags/yubico-piv-tool-${finalAttrs.version}";
+    hash = "sha256-53cgwXMzVKnouwHhbt6pODhjF2MH0sK5CPWpbZe71jE=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail "-Werror" ""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    gengetopt
+    help2man
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    zlib
+  ] ++ (if withApplePCSC then [ darwin.apple_sdk.frameworks.PCSC ] else [ pcsclite ]);
+
+  cmakeFlags = [
+    (lib.cmakeBool "GENERATE_MAN_PAGES" true)
+    (lib.cmakeFeature "BACKEND" (if withApplePCSC then "macscard" else "pcsc"))
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_MANDIR" "share/man")
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [ check ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "yubico-piv-tool-([0-9.]+)$"
+      ];
+    };
+    tests = {
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "yubico-piv-tool --version";
+      };
+    };
+  };
+
+  meta = {
+    homepage = "https://developers.yubico.com/yubico-piv-tool/";
+    changelog = "https://developers.yubico.com/yubico-piv-tool/Release_Notes.html";
+    description = ''
+      Used for interacting with the Privilege and Identification Card (PIV)
+      application on a YubiKey
+    '';
+    longDescription = ''
+      The Yubico PIV tool is used for interacting with the Privilege and
+      Identification Card (PIV) application on a YubiKey.
+      With it you may generate keys on the device, importing keys and
+      certificates, and create certificate requests, and other operations.
+      A shared library and a command-line tool is included.
+    '';
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      viraptor
+      anthonyroussel
+    ];
+    mainProgram = "yubico-piv-tool";
+    pkgConfigModules = [
+      "ykcs11"
+      "ykpiv"
+    ];
+  };
+})
diff --git a/pkgs/tools/misc/yubico-piv-tool/default.nix b/pkgs/tools/misc/yubico-piv-tool/default.nix
deleted file mode 100644
index 8fac43e0f3c1..000000000000
--- a/pkgs/tools/misc/yubico-piv-tool/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, openssl
-, check
-, pcsclite
-, PCSC
-, gengetopt
-, help2man
-, cmake
-, zlib
-, nix-update-script
-, testers
-, withApplePCSC ? stdenv.isDarwin
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "yubico-piv-tool";
-  version = "2.6.0";
-
-  outputs = [ "out" "dev" "man" ];
-
-  src = fetchFromGitHub {
-    owner = "Yubico";
-    repo = "yubico-piv-tool";
-    rev = "refs/tags/yubico-piv-tool-${finalAttrs.version}";
-    hash = "sha256-53cgwXMzVKnouwHhbt6pODhjF2MH0sK5CPWpbZe71jE=";
-  };
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail "-Werror" ""
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    gengetopt
-    help2man
-  ];
-
-  buildInputs = [
-    openssl
-    zlib.dev
-  ]
-  ++ (if withApplePCSC then [ PCSC ] else [ pcsclite ]);
-
-  cmakeFlags = [
-    (lib.cmakeBool "GENERATE_MAN_PAGES" true)
-    (lib.cmakeFeature "BACKEND" (if withApplePCSC then "macscard" else "pcsc"))
-    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
-    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
-    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
-    (lib.cmakeFeature "CMAKE_INSTALL_MANDIR" "share/man")
-  ];
-
-  doCheck = true;
-
-  nativeCheckInputs = [ check ];
-
-  passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [ "--version-regex" "yubico-piv-tool-([0-9.]+)$" ];
-    };
-    tests = {
-      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-      version = testers.testVersion {
-        package = finalAttrs.finalPackage;
-        command = "yubico-piv-tool --version";
-      };
-    };
-  };
-
-  meta = {
-    homepage = "https://developers.yubico.com/yubico-piv-tool/";
-    changelog = "https://developers.yubico.com/yubico-piv-tool/Release_Notes.html";
-    description = ''
-      Used for interacting with the Privilege and Identification Card (PIV)
-      application on a YubiKey
-    '';
-    longDescription = ''
-      The Yubico PIV tool is used for interacting with the Privilege and
-      Identification Card (PIV) application on a YubiKey.
-      With it you may generate keys on the device, importing keys and
-      certificates, and create certificate requests, and other operations.
-      A shared library and a command-line tool is included.
-    '';
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ viraptor anthonyroussel ];
-    mainProgram = "yubico-piv-tool";
-    pkgConfigModules = [ "ykcs11" "ykpiv" ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff352964cc01..375c7bea4d06 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24311,10 +24311,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices SystemConfiguration;
   };
 
-  yubico-piv-tool = callPackage ../tools/misc/yubico-piv-tool {
-    inherit (darwin.apple_sdk.frameworks) PCSC;
-  };
-
   yubihsm-connector = callPackage ../tools/security/yubihsm-connector { };
 
   yubikey-manager = callPackage ../tools/misc/yubikey-manager { };
