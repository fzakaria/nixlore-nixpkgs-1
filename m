From: "Anna Lee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.rmrl: add patch to fix xdg import failure
Date: Tue, 14 Nov 2023 07:17:36 +0000
Message-ID: <267385.patch.cba69cc17dec@nixpkgs.nixlore.dev>
In-Reply-To: <267385@nixpkgs.nixlore.dev>
References: <267385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267385/commits/cba69cc17dec46596c8de8e350d6839904b5802b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

import xdg -> import xdg_base_dirs
https://github.com/naturale0/rmrl/pull/3/commits/6ec915514303d631257a8f9e13fe02a6a8d943a8
---
 pkgs/development/python-modules/rmrl/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rmrl/default.nix b/pkgs/development/python-modules/rmrl/default.nix
index 48a33ca47cde..a5fe64af1645 100644
--- a/pkgs/development/python-modules/rmrl/default.nix
+++ b/pkgs/development/python-modules/rmrl/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
+, fetchpatch
 , poetry-core
 , pdfrw
 , reportlab
@@ -13,11 +14,10 @@
 buildPythonPackage rec {
   pname = "rmrl";
   version = "unstable-2022-12-11";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  format = "pyproject";
-
   src = fetchFromGitHub {
     owner = "naturale0";
     repo = "rmrl";
@@ -25,6 +25,12 @@ buildPythonPackage rec {
     hash = "sha256-13pMfRe2McWDpBTlJy/TBT0W5wyd0EXDoocxeIzmqCo=";
   };
 
+  patches = fetchpatch {
+    name = "use_xdg_base_dirs.patch";
+    url = "https://github.com/naturale0/rmrl/commit/6ec915514303d631257a8f9e13fe02a6a8d943a8.patch";
+    hash = "sha256-SYUbzYMwFcgDEOHYvPdHrbWSErUoxg4DSiMOunorGB4=";
+  };
+
   nativeBuildInputs = [
     poetry-core
   ];
