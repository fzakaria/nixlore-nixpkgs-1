From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nanomq: migrate to by-name
Date: Sat, 27 Jan 2024 22:01:32 +0000
Message-ID: <284345.patch.8413b1ef301f@nixpkgs.nixlore.dev>
In-Reply-To: <284345@nixpkgs.nixlore.dev>
References: <284345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284345/commits/8413b1ef301f3dd404591bcdfc91a77b196665c1
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanomq/package.nix   | 110 +++++++++++++++++++++++++++
 pkgs/servers/mqtt/nanomq/default.nix | 110 ---------------------------
 pkgs/top-level/all-packages.nix      |   2 -
 3 files changed, 110 insertions(+), 112 deletions(-)
 create mode 100644 pkgs/by-name/na/nanomq/package.nix
 delete mode 100644 pkgs/servers/mqtt/nanomq/default.nix

diff --git a/pkgs/by-name/na/nanomq/package.nix b/pkgs/by-name/na/nanomq/package.nix
new file mode 100644
index 000000000000..c172af889fb9
--- /dev/null
+++ b/pkgs/by-name/na/nanomq/package.nix
@@ -0,0 +1,110 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, ninja
+, pkg-config
+, cyclonedds
+, libmysqlclient
+, mariadb
+, mbedtls
+, sqlite
+, zeromq
+, flex
+, bison
+
+# for tests
+, python3
+, mosquitto
+, netcat-gnu
+}:
+
+let
+
+  # exposing as full package in its own right would be a
+  # bit absurd - repo doesn't even have a license.
+  idl-serial = stdenv.mkDerivation {
+    pname = "idl-serial";
+    version = "unstable-2023-09-28";
+
+    src = fetchFromGitHub {
+      owner = "nanomq";
+      repo = "idl-serial";
+      rev = "cf63cb2c4fbe2ecfba569979b89e20e1190b5ed4";
+      hash = "sha256-HM5TSMfEr4uv5BuNCQjyZganSQ/ZqT3xZQp0KLmjIEc=";
+    };
+
+    nativeBuildInputs = [ cmake ninja flex bison ];
+
+    # https://github.com/nanomq/idl-serial/issues/36
+    hardeningDisable = [ "fortify3" ];
+  };
+
+in stdenv.mkDerivation (finalAttrs: {
+  pname = "nanomq";
+  version = "0.21.8";
+
+  src = fetchFromGitHub {
+    owner = "emqx";
+    repo = "nanomq";
+    rev = finalAttrs.version;
+    hash = "sha256-O9UrUkD61OicY1L4sL2PX/9aOpFkJpjm2SWoP2cKXyA=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace "DESTINATION /etc" "DESTINATION $out/etc"
+  '';
+
+  nativeBuildInputs = [ cmake ninja pkg-config idl-serial ];
+
+  buildInputs = [ cyclonedds libmysqlclient mariadb mbedtls sqlite zeromq ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_BENCH" true)
+    (lib.cmakeBool "BUILD_DDS_PROXY" true)
+    (lib.cmakeBool "BUILD_NANOMQ_CLI" true)
+    (lib.cmakeBool "BUILD_ZMQ_GATEWAY" true)
+    (lib.cmakeBool "ENABLE_RULE_ENGINE" true)
+    (lib.cmakeBool "NNG_ENABLE_SQLITE" true)
+    (lib.cmakeBool "NNG_ENABLE_TLS" true)
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=int-conversion";
+
+  # disabled by default - not 100% reliable and making nanomq depend on
+  # mosquitto would annoy people
+  doInstallCheck = false;
+  nativeInstallCheckInputs = [
+    mosquitto
+    netcat-gnu
+    (python3.withPackages (ps: with ps; [ jinja2 requests paho-mqtt ]))
+  ];
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    (
+      cd ..
+
+      # effectively distable this test because it is slow
+      echo > .github/scripts/fuzzy_test.txt
+
+      PATH="$PATH:$out/bin" python .github/scripts/test.py
+    )
+
+    runHook postInstallCheck
+  '';
+
+  passthru.tests = {
+    withInstallChecks = finalAttrs.finalPackage.overrideAttrs (_: { doInstallCheck = true; });
+  };
+
+  meta = with lib; {
+    description = "An ultra-lightweight and blazing-fast MQTT broker for IoT edge";
+    homepage = "https://nanomq.io/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/servers/mqtt/nanomq/default.nix b/pkgs/servers/mqtt/nanomq/default.nix
deleted file mode 100644
index c172af889fb9..000000000000
--- a/pkgs/servers/mqtt/nanomq/default.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, ninja
-, pkg-config
-, cyclonedds
-, libmysqlclient
-, mariadb
-, mbedtls
-, sqlite
-, zeromq
-, flex
-, bison
-
-# for tests
-, python3
-, mosquitto
-, netcat-gnu
-}:
-
-let
-
-  # exposing as full package in its own right would be a
-  # bit absurd - repo doesn't even have a license.
-  idl-serial = stdenv.mkDerivation {
-    pname = "idl-serial";
-    version = "unstable-2023-09-28";
-
-    src = fetchFromGitHub {
-      owner = "nanomq";
-      repo = "idl-serial";
-      rev = "cf63cb2c4fbe2ecfba569979b89e20e1190b5ed4";
-      hash = "sha256-HM5TSMfEr4uv5BuNCQjyZganSQ/ZqT3xZQp0KLmjIEc=";
-    };
-
-    nativeBuildInputs = [ cmake ninja flex bison ];
-
-    # https://github.com/nanomq/idl-serial/issues/36
-    hardeningDisable = [ "fortify3" ];
-  };
-
-in stdenv.mkDerivation (finalAttrs: {
-  pname = "nanomq";
-  version = "0.21.8";
-
-  src = fetchFromGitHub {
-    owner = "emqx";
-    repo = "nanomq";
-    rev = finalAttrs.version;
-    hash = "sha256-O9UrUkD61OicY1L4sL2PX/9aOpFkJpjm2SWoP2cKXyA=";
-    fetchSubmodules = true;
-  };
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace "DESTINATION /etc" "DESTINATION $out/etc"
-  '';
-
-  nativeBuildInputs = [ cmake ninja pkg-config idl-serial ];
-
-  buildInputs = [ cyclonedds libmysqlclient mariadb mbedtls sqlite zeromq ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_BENCH" true)
-    (lib.cmakeBool "BUILD_DDS_PROXY" true)
-    (lib.cmakeBool "BUILD_NANOMQ_CLI" true)
-    (lib.cmakeBool "BUILD_ZMQ_GATEWAY" true)
-    (lib.cmakeBool "ENABLE_RULE_ENGINE" true)
-    (lib.cmakeBool "NNG_ENABLE_SQLITE" true)
-    (lib.cmakeBool "NNG_ENABLE_TLS" true)
-  ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=int-conversion";
-
-  # disabled by default - not 100% reliable and making nanomq depend on
-  # mosquitto would annoy people
-  doInstallCheck = false;
-  nativeInstallCheckInputs = [
-    mosquitto
-    netcat-gnu
-    (python3.withPackages (ps: with ps; [ jinja2 requests paho-mqtt ]))
-  ];
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    (
-      cd ..
-
-      # effectively distable this test because it is slow
-      echo > .github/scripts/fuzzy_test.txt
-
-      PATH="$PATH:$out/bin" python .github/scripts/test.py
-    )
-
-    runHook postInstallCheck
-  '';
-
-  passthru.tests = {
-    withInstallChecks = finalAttrs.finalPackage.overrideAttrs (_: { doInstallCheck = true; });
-  };
-
-  meta = with lib; {
-    description = "An ultra-lightweight and blazing-fast MQTT broker for IoT edge";
-    homepage = "https://nanomq.io/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d6d04d8de07..fdae516de317 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23467,8 +23467,6 @@ with pkgs;
 
   mosquitto = callPackage ../servers/mqtt/mosquitto { };
 
-  nanomq = callPackage ../servers/mqtt/nanomq { };
-
   mps = callPackage ../development/libraries/mps { };
 
   libmpeg2 = callPackage ../development/libraries/libmpeg2 { };
