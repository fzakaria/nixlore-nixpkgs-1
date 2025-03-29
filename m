From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] globalplatform: init at 2.4.0-unstable-2025-03-23
Date: Sat, 29 Mar 2025 07:32:00 +0000
Message-ID: <394207.patch.d07fc5f94358@nixpkgs.nixlore.dev>
In-Reply-To: <394207@nixpkgs.nixlore.dev>
References: <394207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394207/commits/d07fc5f94358ad24b1372d748b663a1ac673ca76
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8da62125ef77ab439a060fd40e75011f76d80e64)
---
 pkgs/by-name/gl/globalplatform/package.nix | 85 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  4 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/gl/globalplatform/package.nix

diff --git a/pkgs/by-name/gl/globalplatform/package.nix b/pkgs/by-name/gl/globalplatform/package.nix
new file mode 100644
index 000000000000..6da23ccfb95d
--- /dev/null
+++ b/pkgs/by-name/gl/globalplatform/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pcsclite,
+  PCSC,
+  pkg-config,
+  cmake,
+  zlib,
+  pandoc,
+  doxygen,
+  graphviz,
+  openssl,
+  cmocka,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "globalplatform";
+  version = "2.4.0-unstable-2025-03-23";
+
+  src = fetchFromGitHub {
+    owner = "kaoh";
+    repo = "globalplatform";
+    rev = "0f970751c5d9e8a7030f897ca2d1b86d0eeba4c2";
+    sha256 = "sha256-H/muc/gY5glXPWKj75fHi6+1DAP91YGAUefdQkX9nfk=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    pandoc
+    doxygen
+    graphviz
+  ];
+
+  buildInputs =
+    [
+      zlib
+      openssl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      pcsclite
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      PCSC
+    ];
+
+  cmakeFlags = [
+    "-DTESTING=ON"
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    cmocka
+  ];
+
+  preCheck = ''
+    cp "$src/gpshell/helloworld.cap" globalplatform/src
+    cp "$src/globalplatform/src/rsa_pub_key_test.pem" globalplatform/src
+  '';
+
+  # libglobalplatform.so uses dlopen() to load specified connection plugins at runtime.
+  # Currently, libgppcscconnectionplugin.so is the only plugin included.
+  # The user has to specify custom plugin locations by setting LD_LIBRARY_PATH.
+
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf $out/lib/libglobalplatform.so --add-rpath "$out/lib"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      install_name_tool -add_rpath "$out/lib" "$out/lib/libglobalplatform.dylib"
+    '';
+
+  meta = {
+    description = "C library + command-line for Open- / GlobalPlatform smart cards";
+    mainProgram = "gpshell";
+    homepage = "https://github.com/kaoh/globalplatform";
+    # Clarify license for GPShell
+    # https://github.com/kaoh/globalplatform/issues/81
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ stargate01 ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cefc96f287eb..21649e27269e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3582,6 +3582,10 @@ with pkgs;
 
   gitqlient = libsForQt5.callPackage ../applications/version-management/gitqlient { };
 
+  globalplatform = callPackage ../by-name/gl/globalplatform/package.nix {
+    inherit (darwin.apple_sdk.frameworks) PCSC;
+  };
+
   glogg = libsForQt5.callPackage ../tools/text/glogg { };
 
   gmrender-resurrect = callPackage ../tools/networking/gmrender-resurrect {
