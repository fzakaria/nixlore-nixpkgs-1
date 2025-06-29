From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cynthion: refactor for 3.13
Date: Sun, 29 Jun 2025 17:52:00 +0000
Message-ID: <421076.patch.9250532b6169@nixpkgs.nixlore.dev>
In-Reply-To: <421076@nixpkgs.nixlore.dev>
References: <421076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421076/commits/9250532b6169f19093fd9286364557dee9a9c677
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cynthion/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cynthion/default.nix b/pkgs/development/python-modules/cynthion/default.nix
index a2bf3b2b2c70..c16d632142ab 100644
--- a/pkgs/development/python-modules/cynthion/default.nix
+++ b/pkgs/development/python-modules/cynthion/default.nix
@@ -9,7 +9,6 @@
   # dependencies
   amaranth,
   apollo-fpga,
-  future,
   libusb1,
   luna-soc,
   luna-usb,
@@ -49,10 +48,11 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  pythonRemoveDeps = [ "future" ];
+
   dependencies = [
     amaranth
     apollo-fpga
-    future
     libusb1
     luna-soc
     luna-usb
@@ -73,9 +73,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "cynthion" ];
 
   meta = {
-    changelog = "https://github.com/greatscottgadgets/cynthion/releases/tag/${src.tag}";
     description = "Python package and utilities for the Great Scott Gadgets Cynthion USB Test Instrument";
     homepage = "https://github.com/greatscottgadgets/cynthion";
+    changelog = "https://github.com/greatscottgadgets/cynthion/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ carlossless ];
   };
