From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/66] python312Packages.python-bsblan: 0.6.2 -> 0.6.4
Date: Wed, 06 Nov 2024 22:19:32 +0000
Message-ID: <354094.patch.fa6db55a556d@nixpkgs.nixlore.dev>
In-Reply-To: <354094@nixpkgs.nixlore.dev>
References: <354094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354094/commits/fa6db55a556dfb9f12faf7d888f06b39647cb363
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/liudger/python-bsblan/compare/refs/tags/v0.6.2...v0.6.4

Changelog: https://github.com/liudger/python-bsblan/releases/tag/v0.6.4
---
 .../python-modules/python-bsblan/default.nix           | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-bsblan/default.nix b/pkgs/development/python-modules/python-bsblan/default.nix
index b6312d2c0178..42e9abe85c3b 100644
--- a/pkgs/development/python-modules/python-bsblan/default.nix
+++ b/pkgs/development/python-modules/python-bsblan/default.nix
@@ -6,9 +6,10 @@
   backoff,
   buildPythonPackage,
   fetchFromGitHub,
+  mashumaro,
+  orjson,
   packaging,
   poetry-core,
-  mashumaro,
   pytest-asyncio,
   pytest-cov-stub,
   pytest-mock,
@@ -19,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "python-bsblan";
-  version = "0.6.2";
+  version = "0.6.4";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -28,7 +29,7 @@ buildPythonPackage rec {
     owner = "liudger";
     repo = "python-bsblan";
     rev = "refs/tags/v${version}";
-    hash = "sha256-/rdYCd5eyFqW96XaIzQOhsApzcTkrI46Gt226sLTLUQ=";
+    hash = "sha256-mOVX65YRDUac0GoB9+tHIYtvNDGyxT0BSsj8I3OzuBI=";
   };
 
   postPatch = ''
@@ -43,8 +44,9 @@ buildPythonPackage rec {
     aiohttp
     async-timeout
     backoff
-    packaging
     mashumaro
+    orjson
+    packaging
     yarl
   ];
 
