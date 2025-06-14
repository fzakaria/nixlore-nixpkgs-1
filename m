From: "Ming-Chuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.streamcontroller-streamdeck: init at 0.1.5
Date: Sat, 14 Jun 2025 01:04:38 +0000
Message-ID: <416567.patch.6e6773c86287@nixpkgs.nixlore.dev>
In-Reply-To: <416567@nixpkgs.nixlore.dev>
References: <416567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416567/commits/6e6773c862873cc2b8238f72e7b282ca45790bda
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a fork of streamdeck package made by streamcontroller author,
required by streamcontroller.

pkgs/development/python-modules/streamcontroller-streamdeck/default.nix
is copied from pkgs/development/python-modules/streamdeck/default.nix
with minor modification.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../streamcontroller-streamdeck/default.nix   | 44 +++++++++++++++++++
 .../hardcode-libusb.patch                     | 13 ++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 3 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/streamcontroller-streamdeck/default.nix
 create mode 100644 pkgs/development/python-modules/streamcontroller-streamdeck/hardcode-libusb.patch

diff --git a/pkgs/development/python-modules/streamcontroller-streamdeck/default.nix b/pkgs/development/python-modules/streamcontroller-streamdeck/default.nix
new file mode 100644
index 000000000000..413ec089a865
--- /dev/null
+++ b/pkgs/development/python-modules/streamcontroller-streamdeck/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+  replaceVars,
+  pkgs,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "streamcontroller-streamdeck";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "streamcontroller_streamdeck";
+    hash = "sha256-JSDCg9PLDqxM1KdoCEnYzJip71re6rdS/mLn6fsGn9E=";
+  };
+
+  patches = [
+    # substitute libusb path
+    (replaceVars ./hardcode-libusb.patch {
+      libusb = "${pkgs.hidapi}/lib/libhidapi-libusb${stdenv.hostPlatform.extensions.sharedLibrary}";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "StreamDeck" ];
+  doCheck = false;
+
+  meta = with lib; {
+    # This is a fork of abcminiuser/python-elgato-streamdeck targeted at StreamController.
+    description = "Python library to control the Elgato Stream Deck";
+    homepage = "https://github.com/StreamController/streamcontroller-python-elgato-streamdeck";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      majiir
+      sifmelcara
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/streamcontroller-streamdeck/hardcode-libusb.patch b/pkgs/development/python-modules/streamcontroller-streamdeck/hardcode-libusb.patch
new file mode 100644
index 000000000000..6ef87025655f
--- /dev/null
+++ b/pkgs/development/python-modules/streamcontroller-streamdeck/hardcode-libusb.patch
@@ -0,0 +1,13 @@
+diff --git a/src/StreamDeck/Transport/LibUSBHIDAPI.py b/src/StreamDeck/Transport/LibUSBHIDAPI.py
+index edf53a1..2d38af3 100644
+--- a/src/StreamDeck/Transport/LibUSBHIDAPI.py
++++ b/src/StreamDeck/Transport/LibUSBHIDAPI.py
+@@ -155,7 +155,7 @@ class LibUSBHIDAPI(Transport):
+ 
+             search_library_names = {
+                 "Windows": ["hidapi.dll", "libhidapi-0.dll", "./hidapi.dll"],
+-                "Linux": ["libhidapi-libusb.so", "libhidapi-libusb.so.0"],
++                "Linux": ["@libusb@"],
+                 "Darwin": ["libhidapi.dylib"],
+                 "FreeBSD": ["libhidapi.so"],
+             }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aacdad283737..93c5393ff1e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18212,6 +18212,10 @@ self: super: with self; {
     callPackage ../development/python-modules/streamcontroller-plugin-tools
       { };
 
+  streamcontroller-streamdeck =
+    callPackage ../development/python-modules/streamcontroller-streamdeck
+      { };
+
   streamdeck = callPackage ../development/python-modules/streamdeck { };
 
   streaming-form-data = callPackage ../development/python-modules/streaming-form-data { };
