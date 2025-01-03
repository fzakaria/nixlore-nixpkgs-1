From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/55] python313Packages.nextcord: fix build
Date: Fri, 03 Jan 2025 14:30:44 +0000
Message-ID: <370625.patch.8152cf0acc7e@nixpkgs.nixlore.dev>
In-Reply-To: <370625@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625/commits/8152cf0acc7eb293cb00c607440c98aa6c7dbc15
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nextcord/default.nix       | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/nextcord/default.nix b/pkgs/development/python-modules/nextcord/default.nix
index 930f2e83216c..6aa365990de3 100644
--- a/pkgs/development/python-modules/nextcord/default.nix
+++ b/pkgs/development/python-modules/nextcord/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  pythonAtLeast,
   pythonOlder,
   fetchFromGitHub,
   substituteAll,
@@ -9,6 +10,7 @@
   libopus,
   aiohttp,
   aiodns,
+  audioop-lts,
   brotli,
   faust-cchardet,
   orjson,
@@ -42,15 +44,19 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  dependencies = [
-    aiodns
-    aiohttp
-    brotli
-    faust-cchardet
-    orjson
-    pynacl
-    setuptools # for pkg_resources, remove with next release
-  ];
+  dependencies =
+    [
+      aiodns
+      aiohttp
+      brotli
+      faust-cchardet
+      orjson
+      pynacl
+      setuptools # for pkg_resources, remove with next release
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      audioop-lts
+    ];
 
   # upstream has no tests
   doCheck = false;
