From: "Klaus Zipfel" <zipfel@iqo.uni-hannover.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhd: fix for python module failing to install
Date: Tue, 23 Apr 2024 12:44:12 +0000
Message-ID: <306273.patch.12f5fb3c3e06@nixpkgs.nixlore.dev>
In-Reply-To: <306273@nixpkgs.nixlore.dev>
References: <306273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306273/commits/12f5fb3c3e069fd91e84353a5d74af7a85b4cdd5
X-GitHub-Login: systemofapwne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/uhd/default.nix      |  8 ++------
 pkgs/applications/radio/uhd/python-api.patch | 20 ++++++++++++++++++++
 2 files changed, 22 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/radio/uhd/python-api.patch

diff --git a/pkgs/applications/radio/uhd/default.nix b/pkgs/applications/radio/uhd/default.nix
index c3f7b58fa1ba..a363768b194a 100644
--- a/pkgs/applications/radio/uhd/default.nix
+++ b/pkgs/applications/radio/uhd/default.nix
@@ -8,12 +8,6 @@
 , boost
 , ncurses
 , enableCApi ? true
-# Although we handle the Python API's dependencies in pythonEnvArg, this
-# feature is currently disabled as upstream attempts to run `python setup.py
-# install` by itself, and it fails because the Python's environment's prefix is
-# not a writable directly. Adding support for this feature would require using
-# python's pypa/build nad pypa/install hooks directly, and currently it is hard
-# to do that because it all happens after a long buildPhase of the C API.
 , enablePythonApi ? false
 , python3
 , buildPackages
@@ -138,6 +132,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Disable tests that fail in the sandbox
     ./no-adapter-tests.patch
+    # Fix for python module failing to install
+    ./python-api.patch
   ];
 
   postPhases = [ "installFirmware" "removeInstalledTests" ]
diff --git a/pkgs/applications/radio/uhd/python-api.patch b/pkgs/applications/radio/uhd/python-api.patch
new file mode 100644
index 000000000000..398031044d31
--- /dev/null
+++ b/pkgs/applications/radio/uhd/python-api.patch
@@ -0,0 +1,20 @@
+diff --git a/host/python/CMakeLists.txt b/host/python/CMakeLists.txt
+index fdf612747..a67631bc0 100644
+--- a/host/python/CMakeLists.txt
++++ b/host/python/CMakeLists.txt
+@@ -174,6 +174,7 @@ add_custom_command(OUTPUT ${TIMESTAMP_FILE}
+   DEPENDS ${PYUHD_FILES})
+ 
+ add_custom_target(pyuhd_library ALL DEPENDS ${TIMESTAMP_FILE} pyuhd)
++set(HAVE_PYTHON_VIRTUALENV FALSE)
+ if(HAVE_PYTHON_VIRTUALENV)
+   message(STATUS "Python virtual environment detected -- Ignoring UHD_PYTHON_DIR.")
+     # In virtualenvs, let setuptools do its thing
+@@ -192,6 +193,7 @@ else()
+             OUTPUT_VARIABLE UHD_PYTHON_DIR OUTPUT_STRIP_TRAILING_WHITESPACE
+         )
+     endif(NOT DEFINED UHD_PYTHON_DIR)
++    string(REGEX REPLACE "^\\.\\./[^/]+/" "" UHD_PYTHON_DIR ${UHD_PYTHON_DIR})
+     file(TO_CMAKE_PATH ${UHD_PYTHON_DIR} UHD_PYTHON_DIR)
+ 
+     message(STATUS "Utilizing the python install directory: ${CMAKE_INSTALL_PREFIX}/${UHD_PYTHON_DIR}")
