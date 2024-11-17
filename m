From: =?utf-8?b?UMOpdGVyIEJvaG5lciAoeHp2Zik=?= <peter@bohner.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pferd: 3.6.0 -> 3.7.0
Date: Sun, 17 Nov 2024 14:56:37 +0000
Message-ID: <356724.patch.06dda4babe70@nixpkgs.nixlore.dev>
In-Reply-To: <356724@nixpkgs.nixlore.dev>
References: <356724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356724/commits/06dda4babe70db4403b40128e893290d8dcb82f5
X-GitHub-Login: x-zvf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update PFERD to latest release. This release fixes the KIT ILIAS Desktop
downloading, which is broke in 3.6.0.
---
 pkgs/by-name/pf/pferd/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pf/pferd/package.nix b/pkgs/by-name/pf/pferd/package.nix
index df6465ff85a8..dc06ea3b3a32 100644
--- a/pkgs/by-name/pf/pferd/package.nix
+++ b/pkgs/by-name/pf/pferd/package.nix
@@ -1,18 +1,18 @@
-{ lib
-, python3Packages
-, fetchFromGitHub
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
 }:
-
 python3Packages.buildPythonApplication rec {
   pname = "pferd";
-  version = "3.6.0";
+  version = "3.7.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "Garmelon";
     repo = "PFERD";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-BUYu04Ie7GNJYUGSH30VbVUQirg1tAl1LY39mnEsLf8=";
+    sha256 = "sha256-4+LlnGv/i9zDf+HeW86PJ6XsPMEkJ0JzhLr14MJ4WKM=";
   };
 
   nativeBuildInputs = with python3Packages; [
@@ -31,7 +31,7 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/Garmelon/PFERD";
     description = "Tool for downloading course-related files from ILIAS";
     license = licenses.mit;
-    maintainers = with maintainers; [ _0xbe7a ];
+    maintainers = with maintainers; [_0xbe7a];
     mainProgram = "pferd";
   };
 }
