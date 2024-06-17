From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paho-mqtt-cpp: migrate to by-name
Date: Mon, 17 Jun 2024 15:54:33 +0000
Message-ID: <320563.patch.ad4d0d761a6a@nixpkgs.nixlore.dev>
In-Reply-To: <320563@nixpkgs.nixlore.dev>
References: <320563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320563/commits/ad4d0d761a6a59be5d0efcc13d1da0d2b9bec620
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paho-mqtt-cpp/package.nix     | 43 +++++++++++++++++++
 .../libraries/paho-mqtt-cpp/default.nix       | 43 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 43 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/pa/paho-mqtt-cpp/package.nix
 delete mode 100644 pkgs/development/libraries/paho-mqtt-cpp/default.nix

diff --git a/pkgs/by-name/pa/paho-mqtt-cpp/package.nix b/pkgs/by-name/pa/paho-mqtt-cpp/package.nix
new file mode 100644
index 000000000000..cf94f358cd24
--- /dev/null
+++ b/pkgs/by-name/pa/paho-mqtt-cpp/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  openssl,
+  paho-mqtt-c,
+  enableStatic ? stdenv.hostPlatform.isStatic,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "paho.mqtt.cpp";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "eclipse";
+    repo = "paho.mqtt.cpp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-XAQSNjO34b2BPzAf7x4a+74UdKFH5lYNMJm4kE16nkA=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    openssl
+    paho-mqtt-c
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "PAHO_WITH_SSL" true)
+    (lib.cmakeBool "PAHO_BUILD_STATIC" enableStatic)
+    (lib.cmakeBool "PAHO_BUILD_SHARED" enableShared)
+  ];
+
+  meta = with lib; {
+    description = "Eclipse Paho MQTT C++ Client Library";
+    homepage = "https://www.eclipse.org/paho/";
+    license = licenses.epl10;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/paho-mqtt-cpp/default.nix b/pkgs/development/libraries/paho-mqtt-cpp/default.nix
deleted file mode 100644
index cf94f358cd24..000000000000
--- a/pkgs/development/libraries/paho-mqtt-cpp/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  openssl,
-  paho-mqtt-c,
-  enableStatic ? stdenv.hostPlatform.isStatic,
-  enableShared ? !stdenv.hostPlatform.isStatic,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "paho.mqtt.cpp";
-  version = "1.4.0";
-
-  src = fetchFromGitHub {
-    owner = "eclipse";
-    repo = "paho.mqtt.cpp";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-XAQSNjO34b2BPzAf7x4a+74UdKFH5lYNMJm4kE16nkA=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    openssl
-    paho-mqtt-c
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "PAHO_WITH_SSL" true)
-    (lib.cmakeBool "PAHO_BUILD_STATIC" enableStatic)
-    (lib.cmakeBool "PAHO_BUILD_SHARED" enableShared)
-  ];
-
-  meta = with lib; {
-    description = "Eclipse Paho MQTT C++ Client Library";
-    homepage = "https://www.eclipse.org/paho/";
-    license = licenses.epl10;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38c65b8f36c0..c3a401d063ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11507,8 +11507,6 @@ with pkgs;
 
   paho-mqtt-c = callPackage ../development/libraries/paho-mqtt-c { };
 
-  paho-mqtt-cpp = callPackage ../development/libraries/paho-mqtt-cpp { };
-
   pakcs = callPackage ../development/compilers/pakcs {
     # Doesn't compile with GHC 9.0 due to whitespace syntax changes
     # see also https://github.com/NixOS/nixpkgs/issues/166108
