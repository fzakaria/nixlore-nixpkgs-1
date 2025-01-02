From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xmrig: move to pkgs/by-name
Date: Thu, 02 Jan 2025 16:52:20 +0000
Message-ID: <370297.patch.88751ab1f8af@nixpkgs.nixlore.dev>
In-Reply-To: <370297@nixpkgs.nixlore.dev>
References: <370297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370297/commits/88751ab1f8af667c46ddd0d53532ae385318e9a4
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xmrig/default.nix      | 73 -------------------
 .../misc/xmrig/donate-level.patch             | 12 ---
 pkgs/applications/misc/xmrig/moneroocean.nix  | 25 -------
 pkgs/applications/misc/xmrig/proxy.nix        | 64 ----------------
 pkgs/by-name/xm/xmrig-mo/package.nix          | 25 +++++++
 pkgs/by-name/xm/xmrig-proxy/package.nix       | 64 ++++++++++++++++
 pkgs/by-name/xm/xmrig/donate-level.patch      | 12 +++
 pkgs/by-name/xm/xmrig/package.nix             | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 --
 9 files changed, 174 insertions(+), 180 deletions(-)
 delete mode 100644 pkgs/applications/misc/xmrig/default.nix
 delete mode 100644 pkgs/applications/misc/xmrig/donate-level.patch
 delete mode 100644 pkgs/applications/misc/xmrig/moneroocean.nix
 delete mode 100644 pkgs/applications/misc/xmrig/proxy.nix
 create mode 100644 pkgs/by-name/xm/xmrig-mo/package.nix
 create mode 100644 pkgs/by-name/xm/xmrig-proxy/package.nix
 create mode 100644 pkgs/by-name/xm/xmrig/donate-level.patch
 create mode 100644 pkgs/by-name/xm/xmrig/package.nix

diff --git a/pkgs/applications/misc/xmrig/default.nix b/pkgs/applications/misc/xmrig/default.nix
deleted file mode 100644
index 9099e8e3dbfe..000000000000
--- a/pkgs/applications/misc/xmrig/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, cmake
-, libuv
-, libmicrohttpd
-, openssl
-, hwloc
-, donateLevel ? 0
-, darwin
-}:
-
-let
-  inherit (darwin.apple_sdk_11_0.frameworks) Carbon CoreServices OpenCL;
-in
-stdenv.mkDerivation rec {
-  pname = "xmrig";
-  version = "6.22.2";
-
-  src = fetchFromGitHub {
-    owner = "xmrig";
-    repo = "xmrig";
-    rev = "v${version}";
-    hash = "sha256-/1pSGbKBfin7xqoILacKp2//65NNiBXZxzhO39FOOjY=";
-  };
-
-  patches = [
-    ./donate-level.patch
-  ];
-
-  postPatch = ''
-    substituteAllInPlace src/donate.h
-    substituteInPlace cmake/OpenSSL.cmake \
-      --replace "set(OPENSSL_USE_STATIC_LIBS TRUE)" "set(OPENSSL_USE_STATIC_LIBS FALSE)"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    libuv
-    libmicrohttpd
-    openssl
-    hwloc
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    Carbon
-    CoreServices
-    OpenCL
-  ];
-
-  inherit donateLevel;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -vD xmrig $out/bin/xmrig
-
-    runHook postInstall
-  '';
-
-  # https://github.com/NixOS/nixpkgs/issues/245534
-  hardeningDisable = [ "fortify" ];
-
-  meta = with lib; {
-    description = "Monero (XMR) CPU miner";
-    homepage = "https://github.com/xmrig/xmrig";
-    license = licenses.gpl3Plus;
-    mainProgram = "xmrig";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ kim0 ];
-  };
-}
diff --git a/pkgs/applications/misc/xmrig/donate-level.patch b/pkgs/applications/misc/xmrig/donate-level.patch
deleted file mode 100644
index 3aaae3e67763..000000000000
--- a/pkgs/applications/misc/xmrig/donate-level.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/donate.h b/src/donate.h
---- a/src/donate.h
-+++ b/src/donate.h
-@@ -46,6 +46,6 @@
-  */
--constexpr const int kDefaultDonateLevel = 1;
--constexpr const int kMinimumDonateLevel = 1;
-+constexpr const int kDefaultDonateLevel = @donateLevel@;
-+constexpr const int kMinimumDonateLevel = @donateLevel@;
- 
- 
- #endif /* XMRIG_DONATE_H */
diff --git a/pkgs/applications/misc/xmrig/moneroocean.nix b/pkgs/applications/misc/xmrig/moneroocean.nix
deleted file mode 100644
index b74ab0803e0f..000000000000
--- a/pkgs/applications/misc/xmrig/moneroocean.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib
-, fetchFromGitHub
-, xmrig
-}:
-
-xmrig.overrideAttrs (oldAttrs: rec {
-  pname = "xmrig-mo";
-  version = "6.22.2-mo1";
-
-  src = fetchFromGitHub {
-    owner = "MoneroOcean";
-    repo = "xmrig";
-    rev = "v${version}";
-    hash = "sha256-pJ4NTdpWCt7C98k1EqGoiU0Lup25Frdm1kFJuwTfXgY=";
-  };
-
-  meta = with lib; {
-    description = "Fork of the XMRig CPU miner with support for algorithm switching";
-    homepage = "https://github.com/MoneroOcean/xmrig";
-    license = licenses.gpl3Plus;
-    mainProgram = "xmrig";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ j0hax redhawk ];
-  };
-})
diff --git a/pkgs/applications/misc/xmrig/proxy.nix b/pkgs/applications/misc/xmrig/proxy.nix
deleted file mode 100644
index 7090f85483b4..000000000000
--- a/pkgs/applications/misc/xmrig/proxy.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  libuv,
-  libmicrohttpd,
-  openssl,
-  darwin,
-}:
-
-let
-  inherit (darwin.apple_sdk_11_0.frameworks) CoreServices IOKit;
-in
-stdenv.mkDerivation rec {
-  pname = "xmrig-proxy";
-  version = "6.22.0";
-
-  src = fetchFromGitHub {
-    owner = "xmrig";
-    repo = "xmrig-proxy";
-    rev = "v${version}";
-    hash = "sha256-qRn/FiYvogGFUIUj3CojtfO6fXRZghH+bgRP+ysI6mc=";
-  };
-
-  postPatch = ''
-    # Link dynamically against libraries instead of statically
-    substituteInPlace CMakeLists.txt \
-      --replace uuid.a uuid
-    substituteInPlace cmake/OpenSSL.cmake \
-      --replace "set(OPENSSL_USE_STATIC_LIBS TRUE)" "set(OPENSSL_USE_STATIC_LIBS FALSE)"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs =
-    [
-      libuv
-      libmicrohttpd
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      CoreServices
-      IOKit
-    ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -vD xmrig-proxy $out/bin/xmrig-proxy
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Monero (XMR) Stratum protocol proxy";
-    mainProgram = "xmrig-proxy";
-    homepage = "https://github.com/xmrig/xmrig-proxy";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ aij ];
-  };
-}
diff --git a/pkgs/by-name/xm/xmrig-mo/package.nix b/pkgs/by-name/xm/xmrig-mo/package.nix
new file mode 100644
index 000000000000..b74ab0803e0f
--- /dev/null
+++ b/pkgs/by-name/xm/xmrig-mo/package.nix
@@ -0,0 +1,25 @@
+{ lib
+, fetchFromGitHub
+, xmrig
+}:
+
+xmrig.overrideAttrs (oldAttrs: rec {
+  pname = "xmrig-mo";
+  version = "6.22.2-mo1";
+
+  src = fetchFromGitHub {
+    owner = "MoneroOcean";
+    repo = "xmrig";
+    rev = "v${version}";
+    hash = "sha256-pJ4NTdpWCt7C98k1EqGoiU0Lup25Frdm1kFJuwTfXgY=";
+  };
+
+  meta = with lib; {
+    description = "Fork of the XMRig CPU miner with support for algorithm switching";
+    homepage = "https://github.com/MoneroOcean/xmrig";
+    license = licenses.gpl3Plus;
+    mainProgram = "xmrig";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ j0hax redhawk ];
+  };
+})
diff --git a/pkgs/by-name/xm/xmrig-proxy/package.nix b/pkgs/by-name/xm/xmrig-proxy/package.nix
new file mode 100644
index 000000000000..7090f85483b4
--- /dev/null
+++ b/pkgs/by-name/xm/xmrig-proxy/package.nix
@@ -0,0 +1,64 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  libuv,
+  libmicrohttpd,
+  openssl,
+  darwin,
+}:
+
+let
+  inherit (darwin.apple_sdk_11_0.frameworks) CoreServices IOKit;
+in
+stdenv.mkDerivation rec {
+  pname = "xmrig-proxy";
+  version = "6.22.0";
+
+  src = fetchFromGitHub {
+    owner = "xmrig";
+    repo = "xmrig-proxy";
+    rev = "v${version}";
+    hash = "sha256-qRn/FiYvogGFUIUj3CojtfO6fXRZghH+bgRP+ysI6mc=";
+  };
+
+  postPatch = ''
+    # Link dynamically against libraries instead of statically
+    substituteInPlace CMakeLists.txt \
+      --replace uuid.a uuid
+    substituteInPlace cmake/OpenSSL.cmake \
+      --replace "set(OPENSSL_USE_STATIC_LIBS TRUE)" "set(OPENSSL_USE_STATIC_LIBS FALSE)"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs =
+    [
+      libuv
+      libmicrohttpd
+      openssl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      CoreServices
+      IOKit
+    ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -vD xmrig-proxy $out/bin/xmrig-proxy
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Monero (XMR) Stratum protocol proxy";
+    mainProgram = "xmrig-proxy";
+    homepage = "https://github.com/xmrig/xmrig-proxy";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ aij ];
+  };
+}
diff --git a/pkgs/by-name/xm/xmrig/donate-level.patch b/pkgs/by-name/xm/xmrig/donate-level.patch
new file mode 100644
index 000000000000..3aaae3e67763
--- /dev/null
+++ b/pkgs/by-name/xm/xmrig/donate-level.patch
@@ -0,0 +1,12 @@
+diff --git a/src/donate.h b/src/donate.h
+--- a/src/donate.h
++++ b/src/donate.h
+@@ -46,6 +46,6 @@
+  */
+-constexpr const int kDefaultDonateLevel = 1;
+-constexpr const int kMinimumDonateLevel = 1;
++constexpr const int kDefaultDonateLevel = @donateLevel@;
++constexpr const int kMinimumDonateLevel = @donateLevel@;
+ 
+ 
+ #endif /* XMRIG_DONATE_H */
diff --git a/pkgs/by-name/xm/xmrig/package.nix b/pkgs/by-name/xm/xmrig/package.nix
new file mode 100644
index 000000000000..9099e8e3dbfe
--- /dev/null
+++ b/pkgs/by-name/xm/xmrig/package.nix
@@ -0,0 +1,73 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, libuv
+, libmicrohttpd
+, openssl
+, hwloc
+, donateLevel ? 0
+, darwin
+}:
+
+let
+  inherit (darwin.apple_sdk_11_0.frameworks) Carbon CoreServices OpenCL;
+in
+stdenv.mkDerivation rec {
+  pname = "xmrig";
+  version = "6.22.2";
+
+  src = fetchFromGitHub {
+    owner = "xmrig";
+    repo = "xmrig";
+    rev = "v${version}";
+    hash = "sha256-/1pSGbKBfin7xqoILacKp2//65NNiBXZxzhO39FOOjY=";
+  };
+
+  patches = [
+    ./donate-level.patch
+  ];
+
+  postPatch = ''
+    substituteAllInPlace src/donate.h
+    substituteInPlace cmake/OpenSSL.cmake \
+      --replace "set(OPENSSL_USE_STATIC_LIBS TRUE)" "set(OPENSSL_USE_STATIC_LIBS FALSE)"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    libuv
+    libmicrohttpd
+    openssl
+    hwloc
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    Carbon
+    CoreServices
+    OpenCL
+  ];
+
+  inherit donateLevel;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -vD xmrig $out/bin/xmrig
+
+    runHook postInstall
+  '';
+
+  # https://github.com/NixOS/nixpkgs/issues/245534
+  hardeningDisable = [ "fortify" ];
+
+  meta = with lib; {
+    description = "Monero (XMR) CPU miner";
+    homepage = "https://github.com/xmrig/xmrig";
+    license = licenses.gpl3Plus;
+    mainProgram = "xmrig";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ kim0 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ed3cf54d85b..6a041b1e8d01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14600,12 +14600,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
-  xmrig = darwin.apple_sdk_11_0.callPackage ../applications/misc/xmrig { };
-
-  xmrig-mo = darwin.apple_sdk_11_0.callPackage ../applications/misc/xmrig/moneroocean.nix { };
-
-  xmrig-proxy = darwin.apple_sdk_11_0.callPackage ../applications/misc/xmrig/proxy.nix { };
-
   monotone = callPackage ../applications/version-management/monotone {
     lua = lua5;
   };
