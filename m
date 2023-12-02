From: "Mika Tammi" <mika.tammi@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pylibftdi: Fix library path substitutions
Date: Sat, 02 Dec 2023 03:32:36 +0000
Message-ID: <271587.patch.b6d1627a788f@nixpkgs.nixlore.dev>
In-Reply-To: <271587@nixpkgs.nixlore.dev>
References: <271587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271587/commits/b6d1627a788fdcc129a46763b5a73fa8c683a58a
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python code has changed to use " from ', and thus the substituteInPlace
in postPatch had stopped working. Fixed it so that it now properly
replaces paths to the libraries again.

Signed-off-by: Mika Tammi <mika.tammi@unikie.com>
---
 pkgs/development/python-modules/pylibftdi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylibftdi/default.nix b/pkgs/development/python-modules/pylibftdi/default.nix
index 32f20e278754..b3412f2da563 100644
--- a/pkgs/development/python-modules/pylibftdi/default.nix
+++ b/pkgs/development/python-modules/pylibftdi/default.nix
@@ -25,8 +25,8 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace src/pylibftdi/driver.py \
-      --replace "self._load_library('libusb')" "cdll.LoadLibrary('${libusb1.out}/lib/libusb-1.0.so')" \
-      --replace "self._load_library('libftdi')" "cdll.LoadLibrary('${libftdi1.out}/lib/libftdi1.so')"
+      --replace "self._load_library(\"libusb\")" "cdll.LoadLibrary('${libusb1.out}/lib/libusb-1.0.so')" \
+      --replace "self._load_library(\"libftdi\")" "cdll.LoadLibrary('${libftdi1.out}/lib/libftdi1.so')"
   '';
 
   pythonImportsCheck = [
