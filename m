From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] av-98: mark as broken
Date: Thu, 17 Oct 2024 01:08:38 +0000
Message-ID: <349175.patch.6671f72cf649@nixpkgs.nixlore.dev>
In-Reply-To: <349175@nixpkgs.nixlore.dev>
References: <349175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349175/commits/6671f72cf649e140576b5fcdadc4b1270e40393c
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/av-98/default.nix        | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/av-98/default.nix b/pkgs/applications/networking/browsers/av-98/default.nix
index d17dfb8e28cb..1356adff7973 100644
--- a/pkgs/applications/networking/browsers/av-98/default.nix
+++ b/pkgs/applications/networking/browsers/av-98/default.nix
@@ -1,6 +1,9 @@
-{ lib, python3Packages, fetchgit }:
-
-python3Packages.buildPythonApplication rec {
+{
+  lib,
+  python3Packages,
+  fetchgit,
+}:
+python3Packages.buildPythonApplication {
   pname = "av-98";
   version = "1.0.2dev";
 
@@ -10,7 +13,10 @@ python3Packages.buildPythonApplication rec {
     sha256 = "09iskh33hl5aaif763j1fmbz7yvf0yqsxycfd41scj7vbwdsbxl0";
   };
 
-  propagatedBuildInputs = with python3Packages; [ ansiwrap cryptography ];
+  propagatedBuildInputs = with python3Packages; [
+    ansiwrap
+    cryptography
+  ];
 
   # No tests are available
   doCheck = false;
@@ -22,5 +28,7 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "av98";
     license = licenses.bsd2;
     maintainers = with maintainers; [ ehmry ];
+
+    broken = true;
   };
 }
