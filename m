From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] handheld-daemon: add option to add adjustor
Date: Tue, 08 Oct 2024 12:28:27 +0000
Message-ID: <347279.patch.66839496f08b@nixpkgs.nixlore.dev>
In-Reply-To: <347279@nixpkgs.nixlore.dev>
References: <347279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347279/commits/66839496f08b6b49e7ffbdb5e58585db69e5e55f
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
index 9d816c17f61c..ba9d17594abf 100644
--- a/pkgs/by-name/ha/handheld-daemon/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon/package.nix
@@ -5,6 +5,8 @@
   lib,
   python3,
   toybox,
+  withAdjustor ? false,
+  adjustor
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "handheld-daemon";
@@ -27,6 +29,8 @@ python3.pkgs.buildPythonApplication rec {
     setuptools
     toybox
     xlib
+  ] ++ lib.optionals withAdjustor [
+    adjustor
   ];
 
   # This package doesn't have upstream tests.
