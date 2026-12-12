From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.httpx2: 2.16.2 -> 2.18.1
Date: Sat, 12 Dec 2026 15:19:26 +0000
Message-ID: <601400.patch.07c0a734b7f7@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/07c0a734b7f78b6e1e730808fd514c749c777163
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151926.iSPYK9CP3cP7U_dcsrdkIxYV7ICrZ72ICeg9ciZdw_k@z>

Diff: https://github.com/pydantic/httpx2/compare/v2.16.2...v2.18.1

Changelog: https://github.com/pydantic/httpx2/blob/v2.18.1/src/httpx2/CHANGELOG.md
---
 pkgs/development/python-modules/httpx2/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/httpx2/default.nix b/pkgs/development/python-modules/httpx2/default.nix
index 60cf0cf8ff11..307b951e546e 100644
--- a/pkgs/development/python-modules/httpx2/default.nix
+++ b/pkgs/development/python-modules/httpx2/default.nix
@@ -3,7 +3,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   isPyPy,
   pythonOlder,
 
@@ -44,24 +43,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "httpx2";
-  version = "2.16.2";
+  version = "2.18.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "httpx2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2wvTzI8E+/QLzlwPKWLqI6uxgGTP6/9Sb2/q4u872tw=";
+    hash = "sha256-ydotOA0Sh+Me/9RHhA3xgFWVvwG1+P+h7T8lLf2ggYs=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "anyio-4.16-compat.patch";
-      url = "https://github.com/pydantic/httpx2/commit/cabbaca8888c32f33371fc85fb86c46cfb571559.patch";
-      hash = "sha256-1X66DVHgQB3Ef1iyU2gg95qOR0n0gdTQUbbCWZd6tCU=";
-    })
-  ];
-
   postPatch = ''
     pushd src/httpx2
   '';
