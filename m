From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.numpyro: 0.15.1 -> 0.15.2
Date: Wed, 31 Jul 2024 06:07:22 +0000
Message-ID: <331205.patch.deba63aadfff@nixpkgs.nixlore.dev>
In-Reply-To: <331205@nixpkgs.nixlore.dev>
References: <331205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331205/commits/deba63aadffff4cc7060831d63f0193059abbeb8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pyro-ppl/numpyro/releases/tag/0.15.2
---
 pkgs/development/python-modules/numpyro/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index 620152dcbfa7..dd5aca045f43 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -3,12 +3,18 @@
   buildPythonPackage,
   pythonOlder,
   fetchPypi,
+
+  # build-system
   setuptools,
+
+  # dependencies
   jax,
   jaxlib,
   multipledispatch,
   numpy,
   tqdm,
+
+  # checks
   funsor,
   pytestCheckHook,
 # TODO: uncomment when tensorflow-probability gets fixed.
@@ -17,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "numpyro";
-  version = "0.15.1";
+  version = "0.15.2";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit version pname;
-    hash = "sha256-HnX6sYRdEpbCMDXHsk1l/h60630ZwmED3SUioLA3wrU=";
+    hash = "sha256-6G3TrDyQ5N2uuzLzzEus1czCtvg3M0wBorLo2vQZozE=";
   };
 
   build-system = [ setuptools ];
