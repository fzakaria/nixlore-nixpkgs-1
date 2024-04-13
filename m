From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] handheld-daemon: format with nixfmt-rfc-style
Date: Sat, 13 Apr 2024 14:17:31 +0000
Message-ID: <303846.patch.a581a28a074a@nixpkgs.nixlore.dev>
In-Reply-To: <303846@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846/commits/a581a28a074a3a8bad48ba2883a320bfb02a5062
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
index 5087698c7934..52b5729bc6f3 100644
--- a/pkgs/by-name/ha/handheld-daemon/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon/package.nix
@@ -1,10 +1,11 @@
-{ config
-, fetchFromGitHub
-, hidapi
-, kmod
-, lib
-, python3
-, toybox
+{
+  config,
+  fetchFromGitHub,
+  hidapi,
+  kmod,
+  lib,
+  python3,
+  toybox,
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "handheld-daemon";
@@ -35,12 +36,12 @@ python3.pkgs.buildPythonApplication rec {
   postPatch = ''
     # handheld-daemon contains a fork of the python module `hid`, so this hook
     # is borrowed from the `hid` derivation.
-    hidapi=${ hidapi }/lib/
+    hidapi=${hidapi}/lib/
     test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
     sed -i -e "s|libhidapi|$hidapi/libhidapi|" src/hhd/controller/lib/hid.py
 
     # The generated udev rules point to /bin/chmod, which does not exist in NixOS
-    chmod=${ toybox }/bin/chmod
+    chmod=${toybox}/bin/chmod
     sed -i -e "s|/bin/chmod|$chmod|" src/hhd/controller/lib/hide.py
   '';
 
