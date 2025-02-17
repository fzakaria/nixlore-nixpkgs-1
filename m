From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.treescope: 0.1.8 -> 0.1.9
Date: Mon, 17 Feb 2025 22:26:02 +0000
Message-ID: <382960.patch.6bb00cb366b8@nixpkgs.nixlore.dev>
In-Reply-To: <382960@nixpkgs.nixlore.dev>
References: <382960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382960/commits/6bb00cb366b81bb6677f2c30c4cde7800ecaa40b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/treescope/compare/refs/tags/v0.1.8...v0.1.9

Changelog: https://github.com/google-deepmind/treescope/releases/tag/v0.1.9
---
 pkgs/development/python-modules/treescope/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/treescope/default.nix b/pkgs/development/python-modules/treescope/default.nix
index 9694de2c4a86..aa889cc114aa 100644
--- a/pkgs/development/python-modules/treescope/default.nix
+++ b/pkgs/development/python-modules/treescope/default.nix
@@ -17,20 +17,22 @@
   # tests
   absl-py,
   jaxlib,
+  omegaconf,
+  pydantic,
   pytestCheckHook,
   torch,
 }:
 
 buildPythonPackage rec {
   pname = "treescope";
-  version = "0.1.8";
+  version = "0.1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google-deepmind";
     repo = "treescope";
     tag = "v${version}";
-    hash = "sha256-/rSQUmmfMPP7sZ6avd9bc4lSW/sHLXLEKKCJdXjBTB4=";
+    hash = "sha256-rLrsG7psY3xkuvNtdRULiMWKzIiWZpJ7TVJhwTNGXRQ=";
   };
 
   build-system = [ flit-core ];
@@ -51,6 +53,8 @@ buildPythonPackage rec {
     absl-py
     jax
     jaxlib
+    omegaconf
+    pydantic
     pytestCheckHook
     torch
   ];
