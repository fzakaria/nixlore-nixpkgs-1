From: "Quentin Smith" <quentin@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nftables: fix Python module
Date: Thu, 04 Apr 2024 15:08:13 +0000
Message-ID: <301572.patch.c82079bf68a0@nixpkgs.nixlore.dev>
In-Reply-To: <301572@nixpkgs.nixlore.dev>
References: <301572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301572/commits/c82079bf68a00cdbfe4298d0347390533aeee061
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nftables 1.0.9+ no longer builds its Python module as part of the
autoconf build. Instead, we need to build it separately with a normal
Python toolchain.
---
 pkgs/os-specific/linux/nftables/default.nix   | 16 +-------------
 .../linux/nftables/fix-py-libnftables.patch   | 13 ------------
 pkgs/os-specific/linux/nftables/python.nix    | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  7 +++----
 4 files changed, 25 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/nftables/fix-py-libnftables.patch
 create mode 100644 pkgs/os-specific/linux/nftables/python.nix

diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
index 3680cd43efb7..95e4183a2fb6 100644
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -5,7 +5,6 @@
 , autoreconfHook
 , withDebugSymbols ? false
 , withCli ? true, libedit
-, withPython ? false, python3
 , withXtables ? true, iptables
 , nixosTests
 }:
@@ -29,25 +28,12 @@ stdenv.mkDerivation rec {
     libmnl libnftnl libpcap
     gmp jansson
   ] ++ lib.optional withCli libedit
-    ++ lib.optional withXtables iptables
-    ++ lib.optionals withPython [
-      python3
-      python3.pkgs.setuptools
-    ];
-
-  patches = [ ./fix-py-libnftables.patch ];
-
-  postPatch = ''
-    substituteInPlace "py/src/nftables.py" \
-      --subst-var-by "out" "$out"
-  '';
+    ++ lib.optional withXtables iptables;
 
   configureFlags = [
     "--with-json"
     (lib.withFeatureAs withCli "cli" "editline")
   ] ++ lib.optional (!withDebugSymbols) "--disable-debug"
-    ++ lib.optional (!withPython) "--disable-python"
-    ++ lib.optional withPython "--enable-python"
     ++ lib.optional withXtables "--with-xtables";
 
   passthru.tests = {
diff --git a/pkgs/os-specific/linux/nftables/fix-py-libnftables.patch b/pkgs/os-specific/linux/nftables/fix-py-libnftables.patch
deleted file mode 100644
index 3ab1e5363019..000000000000
--- a/pkgs/os-specific/linux/nftables/fix-py-libnftables.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/py/src/nftables.py b/py/src/nftables.py
-index f1e43ade..9adcd1be 100644
---- a/py/src/nftables.py
-+++ b/py/src/nftables.py
-@@ -69,7 +69,7 @@ class Nftables:
- 
-     validator = None
- 
--    def __init__(self, sofile="libnftables.so.1"):
-+    def __init__(self, sofile="@out@/lib/libnftables.so.1"):
-         """Instantiate a new Nftables class object.
- 
-         Accepts a shared object file to open, by default standard search path
diff --git a/pkgs/os-specific/linux/nftables/python.nix b/pkgs/os-specific/linux/nftables/python.nix
new file mode 100644
index 000000000000..2f2ee7c71a5f
--- /dev/null
+++ b/pkgs/os-specific/linux/nftables/python.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage
+, nftables-c
+, setuptools
+}:
+
+buildPythonPackage {
+  inherit (nftables-c) pname version src;
+
+  setSourceRoot = "sourceRoot=$(echo */py)";
+  postPatch = ''
+    substituteInPlace src/nftables.py \
+      --replace libnftables.so.1 ${nftables-c}/lib/libnftables.so.1
+  '';
+  format = "pyproject";
+  nativeBuildInputs = [ setuptools ];
+  buildInputs = [ nftables-c ];
+
+  meta = {
+    inherit (nftables-c.meta) description homepage license platforms maintainers;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 308efb49248c..fd210b167285 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8623,10 +8623,9 @@ self: super: with self; {
 
   nfcpy = callPackage ../development/python-modules/nfcpy { };
 
-  nftables = toPythonModule (pkgs.nftables.override {
-    python3 = python;
-    withPython = true;
-  });
+  nftables = callPackage ../os-specific/linux/nftables/python.nix {
+    nftables-c = pkgs.nftables;
+  };
 
   nh3 = callPackage ../development/python-modules/nh3 { };
 
