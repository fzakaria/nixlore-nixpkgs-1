From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.equinox: 0.11.4 -> 0.11.5
Date: Sun, 18 Aug 2024 19:15:19 +0000
Message-ID: <335667.patch.bdfc9f7a981d@nixpkgs.nixlore.dev>
In-Reply-To: <335667@nixpkgs.nixlore.dev>
References: <335667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335667/commits/bdfc9f7a981d5566d2ae76bf8d58dd995920a2a8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/patrick-kidger/equinox/compare/refs/tags/v0.11.4...v0.11.5

Changelog: https://github.com/patrick-kidger/equinox/releases/tag/v0.11.5
---
 .../python-modules/equinox/default.nix        | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/equinox/default.nix b/pkgs/development/python-modules/equinox/default.nix
index 47a1be300568..592d10d8f8cd 100644
--- a/pkgs/development/python-modules/equinox/default.nix
+++ b/pkgs/development/python-modules/equinox/default.nix
@@ -3,12 +3,17 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
-  fetchpatch,
+
+  # build-system
   hatchling,
+
+  # dependencies
   jax,
   jaxlib,
   jaxtyping,
   typing-extensions,
+
+  # checks
   beartype,
   optax,
   pytest-xdist,
@@ -17,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "equinox";
-  version = "0.11.4";
+  version = "0.11.5";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -26,18 +31,9 @@ buildPythonPackage rec {
     owner = "patrick-kidger";
     repo = "equinox";
     rev = "refs/tags/v${version}";
-    hash = "sha256-3OwHND1YEdg/SppqiB7pCdp6v+lYwTbtX07tmyEMWDo=";
+    hash = "sha256-r4HKn+WJmC7BrTeDDAQ1++TpQhhtLcK6HL2CoM/MGx8=";
   };
 
-  patches = [
-    # TODO: remove when next release (0.11.5) is out
-    (fetchpatch {
-      name = "make-tests-pass-with-jaxtyping-0-2-30";
-      url = "https://github.com/patrick-kidger/equinox/commit/cf942646cddffd32519d876c653d09e064bd66b8.patch";
-      hash = "sha256-q/vbvLhqT4q+BK+q5sPVY5arzXCmH5LWxt4evAwywtM=";
-    })
-  ];
-
   build-system = [ hatchling ];
 
   dependencies = [
