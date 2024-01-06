From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.hcs-utils: rename from hcs_utils
Date: Sat, 06 Jan 2024 19:03:59 +0000
Message-ID: <279221.patch.b6ff419d37f2@nixpkgs.nixlore.dev>
In-Reply-To: <279221@nixpkgs.nixlore.dev>
References: <279221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279221/commits/b6ff419d37f2032fcb5ea7e2f98700e07ef38037
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hcs-utils/default.nix      | 33 +++++++++++++++++++
 .../python-modules/hcs_utils/default.nix      | 32 ------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 35 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/python-modules/hcs-utils/default.nix
 delete mode 100644 pkgs/development/python-modules/hcs_utils/default.nix

diff --git a/pkgs/development/python-modules/hcs-utils/default.nix b/pkgs/development/python-modules/hcs-utils/default.nix
new file mode 100644
index 000000000000..2dc90870b614
--- /dev/null
+++ b/pkgs/development/python-modules/hcs-utils/default.nix
@@ -0,0 +1,33 @@
+{ lib, pythonOlder, buildPythonPackage, fetchPypi, six, glibcLocales, pytest }:
+
+buildPythonPackage rec {
+  pname = "hcs-utils";
+  version = "2.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "hcs_utils";
+    inherit version;
+    sha256 = "04xq69hrys8lf9kp8pva0c4aphjjfw412km7c32ydkwq0i59rhp2";
+  };
+
+  LC_ALL="en_US.UTF-8";
+
+  checkPhase = ''
+    # root does not has /root as home in sandbox
+    py.test -k 'not test_expand' hcs_utils/test
+  '';
+
+  buildInputs = [ six glibcLocales ];
+  nativeCheckInputs = [ pytest ];
+
+  disabled = pythonOlder "3.4";
+
+  meta = with lib; {
+    description = "Library collecting some useful snippets";
+    homepage    = "https://pypi.python.org/pypi/hcs_utils/1.3";
+    license     = licenses.isc;
+    maintainers = with maintainers; [ lovek323 ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/development/python-modules/hcs_utils/default.nix b/pkgs/development/python-modules/hcs_utils/default.nix
deleted file mode 100644
index 5deb7c35acde..000000000000
--- a/pkgs/development/python-modules/hcs_utils/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, pythonOlder, buildPythonPackage, fetchPypi, six, glibcLocales, pytest }:
-
-buildPythonPackage rec {
-  pname = "hcs_utils";
-  version = "2.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "04xq69hrys8lf9kp8pva0c4aphjjfw412km7c32ydkwq0i59rhp2";
-  };
-
-  LC_ALL="en_US.UTF-8";
-
-  checkPhase = ''
-    # root does not has /root as home in sandbox
-    py.test -k 'not test_expand' hcs_utils/test
-  '';
-
-  buildInputs = [ six glibcLocales ];
-  nativeCheckInputs = [ pytest ];
-
-  disabled = pythonOlder "3.4";
-
-  meta = with lib; {
-    description = "Library collecting some useful snippets";
-    homepage    = "https://pypi.python.org/pypi/hcs_utils/1.3";
-    license     = licenses.isc;
-    maintainers = with maintainers; [ lovek323 ];
-    platforms   = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 679c56170c6a..3add35b08057 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -193,6 +193,7 @@ mapAliases ({
   HAP-python = hap-python; # added 2021-06-01
   hangups = throw "hangups was removed because Google Hangouts has been shut down"; # added 2023-02-13
   hbmqtt = throw "hbmqtt was removed because it is no longer maintained"; # added 2021-11-07
+  hcs_utils = hcs-utils; # added 2024-01-06
   hdlparse = throw "hdlparse has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-01-18
   hglib = python-hglib; # added 2023-10-13
   homeassistant-pyozw = throw "homeassistant-pyozw has been removed, as it was packaged for home-assistant which has removed it as a dependency."; # added 2024-01-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 371ecceb633a..deb7247a0325 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5066,7 +5066,7 @@ self: super: with self; {
 
   hcloud = callPackage ../development/python-modules/hcloud { };
 
-  hcs_utils = callPackage ../development/python-modules/hcs_utils { };
+  hcs-utils = callPackage ../development/python-modules/hcs-utils { };
 
   hdbscan = callPackage ../development/python-modules/hdbscan { };
 
