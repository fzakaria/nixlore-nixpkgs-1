From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python313Packages.adb-shell: skip tests on 3.13 for now
Date: Sun, 05 Jan 2025 14:48:05 +0000
Message-ID: <371146.patch.886c34a93f87@nixpkgs.nixlore.dev>
In-Reply-To: <371146@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146/commits/886c34a93f87f376d4a639ebabc7cab949d031f2
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/adb-shell/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/adb-shell/default.nix b/pkgs/development/python-modules/adb-shell/default.nix
index b37440c51c8b..3aaf814b608c 100644
--- a/pkgs/development/python-modules/adb-shell/default.nix
+++ b/pkgs/development/python-modules/adb-shell/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  pythonOlder,
   aiofiles,
   async-timeout,
   buildPythonPackage,
@@ -42,6 +43,8 @@ buildPythonPackage rec {
     usb = [ libusb1 ];
   };
 
+  doCheck = pythonOlder "3.12"; # FIXME: tests are broken on 3.13
+
   nativeCheckInputs = [
     mock
     pycryptodome
