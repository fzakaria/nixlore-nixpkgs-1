From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] ndn-cxx: move to by-name
Date: Mon, 29 Jul 2024 16:48:03 +0000
Message-ID: <330897.patch.4597d7fe6e2a@nixpkgs.nixlore.dev>
In-Reply-To: <330897@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897/commits/4597d7fe6e2a1c5871eac2488d5171db39e3db4d
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nd/ndn-cxx/package.nix           | 77 +++++++++++++++++++
 .../development/libraries/ndn-cxx/default.nix | 77 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 77 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/nd/ndn-cxx/package.nix
 delete mode 100644 pkgs/development/libraries/ndn-cxx/default.nix

diff --git a/pkgs/by-name/nd/ndn-cxx/package.nix b/pkgs/by-name/nd/ndn-cxx/package.nix
new file mode 100644
index 000000000000..144d79262c84
--- /dev/null
+++ b/pkgs/by-name/nd/ndn-cxx/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  doxygen,
+  pkg-config,
+  python3,
+  python3Packages,
+  wafHook,
+  boost,
+  openssl,
+  sqlite,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ndn-cxx";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "named-data";
+    repo = "ndn-cxx";
+    rev = "ndn-cxx-${version}";
+    sha256 = "sha256-u9+QxqdCET1f5B54HF+Jk/YuQvhcYWsPNIVHi5l0XTM=";
+  };
+
+  nativeBuildInputs = [
+    doxygen
+    pkg-config
+    python3
+    python3Packages.sphinx
+    wafHook
+  ];
+
+  buildInputs = [
+    boost
+    openssl
+    sqlite
+  ];
+
+  wafConfigureFlags = [
+    "--with-openssl=${openssl.dev}"
+    "--boost-includes=${boost.dev}/include"
+    "--boost-libs=${boost.out}/lib"
+    "--with-tests"
+  ];
+
+  doCheck = false; # some tests fail in upstream, some fail because of the sandbox environment
+  checkPhase = ''
+    runHook preCheck
+    LD_PRELOAD=build/libndn-cxx.so build/unit-tests
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    homepage = "https://named-data.net/";
+    description = "Named Data Networking (NDN) or Content Centric Networking (CCN) abstraction";
+    longDescription = ''
+      ndn-cxx is a C++ library, implementing Named Data Networking (NDN)
+      primitives that can be used to implement various NDN applications.
+      NDN operates by addressing and delivering Content Objects directly
+      by Name instead of merely addressing network end-points. In addition,
+      the NDN security model explicitly secures individual Content Objects
+      rather than securing the connection or “pipe”. Named and secured
+      content resides in distributed caches automatically populated on
+      demand or selectively pre-populated. When requested by name, NDN
+      delivers named content to the user from the nearest cache, thereby
+      traversing fewer network hops, eliminating redundant requests,
+      and consuming less resources overall.
+    '';
+    license = licenses.lgpl3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      sjmackenzie
+      bertof
+    ];
+  };
+}
diff --git a/pkgs/development/libraries/ndn-cxx/default.nix b/pkgs/development/libraries/ndn-cxx/default.nix
deleted file mode 100644
index 144d79262c84..000000000000
--- a/pkgs/development/libraries/ndn-cxx/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  doxygen,
-  pkg-config,
-  python3,
-  python3Packages,
-  wafHook,
-  boost,
-  openssl,
-  sqlite,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ndn-cxx";
-  version = "0.9.0";
-
-  src = fetchFromGitHub {
-    owner = "named-data";
-    repo = "ndn-cxx";
-    rev = "ndn-cxx-${version}";
-    sha256 = "sha256-u9+QxqdCET1f5B54HF+Jk/YuQvhcYWsPNIVHi5l0XTM=";
-  };
-
-  nativeBuildInputs = [
-    doxygen
-    pkg-config
-    python3
-    python3Packages.sphinx
-    wafHook
-  ];
-
-  buildInputs = [
-    boost
-    openssl
-    sqlite
-  ];
-
-  wafConfigureFlags = [
-    "--with-openssl=${openssl.dev}"
-    "--boost-includes=${boost.dev}/include"
-    "--boost-libs=${boost.out}/lib"
-    "--with-tests"
-  ];
-
-  doCheck = false; # some tests fail in upstream, some fail because of the sandbox environment
-  checkPhase = ''
-    runHook preCheck
-    LD_PRELOAD=build/libndn-cxx.so build/unit-tests
-    runHook postCheck
-  '';
-
-  meta = with lib; {
-    homepage = "https://named-data.net/";
-    description = "Named Data Networking (NDN) or Content Centric Networking (CCN) abstraction";
-    longDescription = ''
-      ndn-cxx is a C++ library, implementing Named Data Networking (NDN)
-      primitives that can be used to implement various NDN applications.
-      NDN operates by addressing and delivering Content Objects directly
-      by Name instead of merely addressing network end-points. In addition,
-      the NDN security model explicitly secures individual Content Objects
-      rather than securing the connection or “pipe”. Named and secured
-      content resides in distributed caches automatically populated on
-      demand or selectively pre-populated. When requested by name, NDN
-      delivers named content to the user from the nearest cache, thereby
-      traversing fewer network hops, eliminating redundant requests,
-      and consuming less resources overall.
-    '';
-    license = licenses.lgpl3;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      sjmackenzie
-      bertof
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0548c23bb748..bb2bdbc212b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19207,8 +19207,6 @@ with pkgs;
     cudaPackages = cudaPackages_11;
   };
 
-  ndn-cxx = callPackage ../development/libraries/ndn-cxx { };
-
   ndn-tools = callPackage ../tools/networking/ndn-tools { };
 
   nfd = callPackage ../servers/nfd { };
