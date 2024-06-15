From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.aiorun: 2023.7.2 -> 2024.5.1
Date: Sat, 15 Jun 2024 17:53:00 +0000
Message-ID: <320104.patch.1ef544b0a17d@nixpkgs.nixlore.dev>
In-Reply-To: <320104@nixpkgs.nixlore.dev>
References: <320104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320104/commits/1ef544b0a17df6796140bbb47dfc6c158983fb44
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cjrh/aiorun/compare/refs/tags/v2023.7.2...v2024.5.1

Changelog: https://github.com/cjrh/aiorun/blob/v2024.5.1/CHANGES
---
 .../development/python-modules/aiorun/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/aiorun/default.nix b/pkgs/development/python-modules/aiorun/default.nix
index 318411ae9a5d..444d7d5bea30 100644
--- a/pkgs/development/python-modules/aiorun/default.nix
+++ b/pkgs/development/python-modules/aiorun/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
-  fetchpatch,
   flit-core,
   pygments,
   pytestCheckHook,
@@ -12,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "aiorun";
-  version = "2023.7.2";
+  version = "2024.5.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,18 +20,9 @@ buildPythonPackage rec {
     owner = "cjrh";
     repo = "aiorun";
     rev = "refs/tags/v${version}";
-    hash = "sha256-3AGsT8IUNi5SZHBsBfd7akj8eQ+xb0mrR7ydIr3T8gs=";
+    hash = "sha256-7wgsj44sX2Be/QyvG7KgQ/xSgsr+WPh7eeROeICSHGw=";
   };
 
-  patches = [
-    # Raise flit-core version constrains
-    (fetchpatch {
-      # https://github.com/cjrh/aiorun/pull/85
-      url = "https://github.com/cjrh/aiorun/commit/a0c027ea331167712738e35ca70fefcd794e16d5.patch";
-      hash = "sha256-M1rcrkdFcoFa3IncPnJaRhnXbelyk56QnMGtmgB6bvk=";
-    })
-  ];
-
   build-system = [ flit-core ];
 
   dependencies = [ pygments ];
@@ -42,7 +32,6 @@ buildPythonPackage rec {
     uvloop
   ];
 
-  # allow for writable directory for darwin
   preBuild = ''
     export HOME=$TMPDIR
   '';
