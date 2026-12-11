From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zcbor: 0.9.1 -> 0.9.3
Date: Fri, 11 Dec 2026 16:16:20 +0000
Message-ID: <600890.patch.59de5de114a6@nixpkgs.nixlore.dev>
In-Reply-To: <600890@nixpkgs.nixlore.dev>
References: <600890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600890/commits/59de5de114a65627280d1400c68b2f1e4c24b35a
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/NordicSemiconductor/zcbor/releases/tag/0.9.3

0.9.3 includes the cbor2 6 support from nordicsemi/zcbor#668, so the backported patches are no
longer necessary.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/zcbor/default.nix          | 49 +------------------
 1 file changed, 2 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/python-modules/zcbor/default.nix b/pkgs/development/python-modules/zcbor/default.nix
index 058be3199549..bc8b93de86db 100644
--- a/pkgs/development/python-modules/zcbor/default.nix
+++ b/pkgs/development/python-modules/zcbor/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
 
   # build dependencies
   setuptools,
@@ -15,58 +14,14 @@
 
 buildPythonPackage rec {
   pname = "zcbor";
-  version = "0.9.1";
+  version = "0.9.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wEkYOS4tuxTG8DjXduLqawnDS6ECiwRardfDqVYWvDg=";
+    hash = "sha256-RVup+0y6Xf0TWgKc1PELBFR04LXr/Bn9BdW13/iHzGs=";
   };
 
-  # https://github.com/nordicsemi/zcbor/pull/668, also fixed in the next upstream release
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/nordicsemi/zcbor/commit/59f5fc0f71153be58fd87071ed9eff7452c86acc.patch";
-      excludes = [
-        "scripts/requirements-base.txt"
-        "tests/*"
-      ];
-      hash = "sha256-DHbooKWQMvAGdR5E1sC9njMyz2AK7/dt7yhLDjNQ4qE=";
-    })
-    (fetchpatch {
-      url = "https://github.com/nordicsemi/zcbor/commit/e64f102ad4242304aa506e429f724f2816df3045.patch";
-      excludes = [
-        "scripts/requirements-base.txt"
-        "tests/*"
-      ];
-      hash = "sha256-EPJSmAYjpd9yYiMl+Krm24veVcyvtKNj5SHtMw4D4Cc=";
-    })
-    (fetchpatch {
-      url = "https://github.com/nordicsemi/zcbor/commit/4ec3d244cf3f23825c5e661b0ef1aab2b4012e72.patch";
-      excludes = [
-        "scripts/requirements-base.txt"
-        "tests/*"
-      ];
-      hash = "sha256-Nz02yCVkr0rYNjI9XbKcXo1zDT4HOREoejANtZVNMIQ=";
-    })
-    (fetchpatch {
-      url = "https://github.com/nordicsemi/zcbor/commit/3d9eae8c28e2341ed4796236f42cc944230344a0.patch";
-      excludes = [
-        "scripts/requirements-base.txt"
-        "tests/*"
-      ];
-      hash = "sha256-aJcs8GrsAXvlDtalmiUQw5FA2L/YmxwoPeRjzu3aF/s=";
-    })
-    (fetchpatch {
-      url = "https://github.com/nordicsemi/zcbor/commit/b63e811af7847baec7d8a738a14a7f1e9b8db84d.patch";
-      excludes = [
-        "scripts/requirements-base.txt"
-        "tests/*"
-      ];
-      hash = "sha256-tc7t2jf4QG8HS4azTREO2rewZyVzTjIg7UC5hPs41iE=";
-    })
-  ];
-
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
