From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] adjustor: refactor
Date: Tue, 08 Oct 2024 12:28:34 +0000
Message-ID: <347279.patch.ba8c6c754f2f@nixpkgs.nixlore.dev>
In-Reply-To: <347279@nixpkgs.nixlore.dev>
References: <347279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347279/commits/ba8c6c754f2f35b3ae682fde7b6b0e494d000050
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Refactored adjustor to be more similar to handheld-daemon
---
 pkgs/by-name/ad/adjustor/package.nix | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adjustor/package.nix b/pkgs/by-name/ad/adjustor/package.nix
index fa58505b520f..7f6d787ce37d 100644
--- a/pkgs/by-name/ad/adjustor/package.nix
+++ b/pkgs/by-name/ad/adjustor/package.nix
@@ -1,9 +1,13 @@
 {
   fetchFromGitHub,
   lib,
-  python3,
+  python3Packages,
+
+  # Dependencies
+  kmod,
+  util-linux,
 }:
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonPackage rec {
   pname = "adjustor";
   version = "3.6.1";
   pyproject = true;
@@ -15,13 +19,28 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-A5IdwuhsK9umMtsUR7CpREGxbTYuJNPV4MT+6wqcWT8=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
+  # This package relies on several programs expected to be on the user's PATH.
+  # We take a more reproducible approach by patching the absolute path to each of these required
+  # binaries.
+  postPatch = ''
+    substituteInPlace src/adjustor/core/acpi.py \
+      --replace-fail '"modprobe"' '"${lib.getExe' kmod "modprobe"}"'
+
+    substituteInPlace src/adjustor/fuse/utils.py \
+      --replace-fail 'f"mount' 'f"${lib.getExe' util-linux "mount"}'
+  '';
+
+  build-system = with python3Packages; [
     setuptools
+  ];
+
+  dependencies = with python3Packages; [
     rich
     pyroute2
     fuse
     pygobject3
     dbus-python
+    kmod
   ];
 
   # This package doesn't have upstream tests.
