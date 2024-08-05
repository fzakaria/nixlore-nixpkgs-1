From: "JeppeX" <jesperi.luoto@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixing to correct nixfmt
Date: Mon, 05 Aug 2024 13:35:35 +0000
Message-ID: <332485.patch.c4ec304bfc49@nixpkgs.nixlore.dev>
In-Reply-To: <332485@nixpkgs.nixlore.dev>
References: <332485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332485/commits/c4ec304bfc49bfa489f68d0953bed45185104257
X-GitHub-Login: JeppeX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-escpos/default.nix  | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-escpos/default.nix b/pkgs/development/python-modules/python-escpos/default.nix
index f5c6beba80c9..44e1b5bade8d 100644
--- a/pkgs/development/python-modules/python-escpos/default.nix
+++ b/pkgs/development/python-modules/python-escpos/default.nix
@@ -1,6 +1,20 @@
-{ lib, buildPythonPackage, fetchPypi, pythonOlder, pillow, appdirs, argcomplete
-, pyserial, pyusb, pyyaml, qrcode, six, setuptools-scm, python-barcode
-, importlib-resources }:
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  pillow,
+  appdirs,
+  argcomplete,
+  pyserial,
+  pyusb,
+  pyyaml,
+  qrcode,
+  six,
+  setuptools-scm,
+  python-barcode,
+  importlib-resources,
+}:
 
 buildPythonPackage rec {
   pname = "python-escpos";
@@ -34,8 +48,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library to manipulate ESC/POS printers";
     homepage = "https://github.com/python-escpos/python-escpos";
-    changelog =
-      "https://github.com/python-escpos/python-escpos/blob/v${version}/CHANGELOG.rst";
+    changelog = "https://github.com/python-escpos/python-escpos/blob/v${version}/CHANGELOG.rst";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ JeppeX ];
   };
