From: "cooparo" <cooparo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-bitcoinlib: rename from bitcoinlib
Date: Sat, 23 Nov 2024 16:44:48 +0000
Message-ID: <358492.patch.7233ce069735@nixpkgs.nixlore.dev>
In-Reply-To: <358492@nixpkgs.nixlore.dev>
References: <358492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358492/commits/7233ce069735eb0236e61d3aaf5add448e425560
X-GitHub-Login: cooparo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zeronet-conservancy/package.nix        |  2 +-
 pkgs/by-name/ze/zeronet/package.nix           |  2 +-
 .../python-modules/bitcoinlib/default.nix     | 42 -------------------
 .../python-modules/opentimestamps/default.nix |  4 +-
 .../python-bitcoinlib/default.nix             | 42 +++++++++++++++++++
 .../prometheus/bitcoin-exporter.nix           |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +-
 7 files changed, 48 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bitcoinlib/default.nix
 create mode 100644 pkgs/development/python-modules/python-bitcoinlib/default.nix

diff --git a/pkgs/by-name/ze/zeronet-conservancy/package.nix b/pkgs/by-name/ze/zeronet-conservancy/package.nix
index 284578460a04..0477684142c1 100644
--- a/pkgs/by-name/ze/zeronet-conservancy/package.nix
+++ b/pkgs/by-name/ze/zeronet-conservancy/package.nix
@@ -18,7 +18,7 @@ python3Packages.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3Packages; [
     gevent msgpack base58 merkletools rsa pysocks pyasn1 websocket-client
-    gevent-websocket rencode bitcoinlib maxminddb pyopenssl rich defusedxml
+    gevent-websocket rencode python-bitcoinlib maxminddb pyopenssl rich defusedxml
     pyaes coincurve
   ];
 
diff --git a/pkgs/by-name/ze/zeronet/package.nix b/pkgs/by-name/ze/zeronet/package.nix
index d0a358a5ba15..d3ffcf81a889 100644
--- a/pkgs/by-name/ze/zeronet/package.nix
+++ b/pkgs/by-name/ze/zeronet/package.nix
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3Packages; [
     gevent msgpack base58 merkletools rsa pysocks pyasn1 websocket-client
-    gevent-websocket rencode bitcoinlib maxminddb pyopenssl
+    gevent-websocket rencode python-bitcoinlib maxminddb pyopenssl
   ];
 
   buildPhase = ''
diff --git a/pkgs/development/python-modules/bitcoinlib/default.nix b/pkgs/development/python-modules/bitcoinlib/default.nix
deleted file mode 100644
index 910e3ea654a9..000000000000
--- a/pkgs/development/python-modules/bitcoinlib/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildPythonPackage,
-  isPy3k,
-  fetchFromGitHub,
-  openssl,
-}:
-
-buildPythonPackage rec {
-  pname = "bitcoinlib";
-  version = "0.12.2";
-  format = "setuptools";
-
-  disabled = !isPy3k;
-
-  src = fetchFromGitHub {
-    owner = "petertodd";
-    repo = "python-bitcoinlib";
-    rev = "refs/tags/python-bitcoinlib-v${version}";
-    hash = "sha256-jfd2Buy6GSCH0ZeccRREC1NmlS6Mq1qtNv/NLNJOsX0=";
-  };
-
-  postPatch = ''
-    substituteInPlace bitcoin/core/key.py --replace \
-      "ctypes.util.find_library('ssl.35') or ctypes.util.find_library('ssl') or ctypes.util.find_library('libeay32')" \
-      "'${lib.getLib openssl}/lib/libssl${stdenv.hostPlatform.extensions.sharedLibrary}'"
-  '';
-
-  pythonImportsCheck = [
-    "bitcoin"
-    "bitcoin.core.key"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/petertodd/python-bitcoinlib";
-    description = "Easy interface to the Bitcoin data structures and protocol";
-    changelog = "https://github.com/petertodd/python-bitcoinlib/raw/${src.rev}/release-notes.md";
-    license = with licenses; [ lgpl3Plus ];
-    maintainers = with maintainers; [ jb55 ];
-  };
-}
diff --git a/pkgs/development/python-modules/opentimestamps/default.nix b/pkgs/development/python-modules/opentimestamps/default.nix
index 5a9c412dcd54..2f7936888b69 100644
--- a/pkgs/development/python-modules/opentimestamps/default.nix
+++ b/pkgs/development/python-modules/opentimestamps/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  bitcoinlib,
+  python-bitcoinlib,
   buildPythonPackage,
   fetchFromGitHub,
   gitpython,
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    bitcoinlib
+    python-bitcoinlib
     gitpython
     pycryptodomex
   ];
diff --git a/pkgs/development/python-modules/python-bitcoinlib/default.nix b/pkgs/development/python-modules/python-bitcoinlib/default.nix
new file mode 100644
index 000000000000..745ba8e25bc5
--- /dev/null
+++ b/pkgs/development/python-modules/python-bitcoinlib/default.nix
@@ -0,0 +1,42 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  isPy3k,
+  fetchFromGitHub,
+  openssl,
+}:
+
+buildPythonPackage rec {
+  pname = "python-bitcoinlib";
+  version = "0.12.2";
+  format = "setuptools";
+
+  disabled = !isPy3k;
+
+  src = fetchFromGitHub {
+    owner = "petertodd";
+    repo = "python-bitcoinlib";
+    rev = "refs/tags/python-bitcoinlib-v${version}";
+    hash = "sha256-jfd2Buy6GSCH0ZeccRREC1NmlS6Mq1qtNv/NLNJOsX0=";
+  };
+
+  postPatch = ''
+    substituteInPlace bitcoin/core/key.py --replace \
+      "ctypes.util.find_library('ssl.35') or ctypes.util.find_library('ssl') or ctypes.util.find_library('libeay32')" \
+      "'${lib.getLib openssl}/lib/libssl${stdenv.hostPlatform.extensions.sharedLibrary}'"
+  '';
+
+  pythonImportsCheck = [
+    "bitcoin"
+    "bitcoin.core.key"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/petertodd/python-bitcoinlib";
+    description = "Easy interface to the Bitcoin data structures and protocol";
+    changelog = "https://github.com/petertodd/python-bitcoinlib/raw/${src.rev}/release-notes.md";
+    license = with licenses; [ lgpl3Plus ];
+    maintainers = with maintainers; [ jb55 ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix b/pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix
index dace095e13d2..2f92d69d3560 100644
--- a/pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication rec {
   # The makefile builds docker containers.
   dontBuild = true;
 
-  propagatedBuildInputs = with python3Packages; [ prometheus-client bitcoinlib riprova ];
+  propagatedBuildInputs = with python3Packages; [ prometheus-client python-bitcoinlib riprova ];
 
   installPhase = ''
     mkdir -p $out/bin
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c4cd60b6fad7..df98b45c231b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1657,7 +1657,7 @@ self: super: with self; {
 
   bitbox02 = callPackage ../development/python-modules/bitbox02 { };
 
-  bitcoinlib = callPackage ../development/python-modules/bitcoinlib { };
+  python-bitcoinlib = callPackage ../development/python-modules/python-bitcoinlib { };
 
   bitcoin-utils-fork-minimal = callPackage ../development/python-modules/bitcoin-utils-fork-minimal { };
 
