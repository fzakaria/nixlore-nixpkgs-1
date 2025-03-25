From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpr: init at 0.11.0
Date: Tue, 25 Mar 2025 09:17:26 +0000
Message-ID: <393020.patch.7304146d6c9d@nixpkgs.nixlore.dev>
In-Reply-To: <393020@nixpkgs.nixlore.dev>
References: <393020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393020/commits/7304146d6c9d27f2be7a022e108999b1d80054ec
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpr/package.nix | 61 +++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/cp/cpr/package.nix

diff --git a/pkgs/by-name/cp/cpr/package.nix b/pkgs/by-name/cp/cpr/package.nix
new file mode 100644
index 000000000000..9a587976dc07
--- /dev/null
+++ b/pkgs/by-name/cp/cpr/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  openssl,
+  curl,
+  zlib,
+  gtest,
+  cppcheck,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cpr";
+  version = "1.11.0";
+
+  src = fetchFromGitHub {
+    owner = "libcpr";
+    repo = "cpr";
+    tag = finalAttrs.version;
+    hash = "sha256-jWyss0krj8MVFqU1LAig+4UbXO5pdcWIT+hCs9DxemM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    gtest
+    cppcheck
+  ];
+
+  buildInputs = [
+    openssl
+    zlib
+    curl
+  ];
+
+  cmakeFlags = [
+    # NOTE: Does not build with CPPCHECK
+    # (lib.cmakeBool "CPR_ENABLE_CPPCHECK" true)
+    (lib.cmakeBool "CPR_BUILD_TEST" true)
+    (lib.cmakeBool "CURL_ZLIB" false)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "CPR_USE_SYSTEM_CURL" true)
+    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
+  ];
+
+  # Install headers
+  postInstall = ''
+    mkdir -p $out/include
+    cp -r $src/include/* $out/include/
+  '';
+
+  meta = {
+    description = "C++ Requests: Curl for People, a spiritual port of Python Requests";
+    homepage = "https://github.com/libcpr/cpr";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ phodina ];
+  };
+})
