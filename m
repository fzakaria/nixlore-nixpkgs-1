From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dask: 2026.8.0 -> 2026.11.0
Date: Sat, 12 Dec 2026 11:24:12 +0000
Message-ID: <601262.patch.b998f2000902@nixpkgs.nixlore.dev>
In-Reply-To: <601262@nixpkgs.nixlore.dev>
References: <601262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601262/commits/b998f20009026592d969790c4f328325adecfe0f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask/dask/compare/2026.8.0...2026.11.0

Changelog: https://docs.dask.org/en/latest/changelog.html
---
 pkgs/development/python-modules/dask/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
index 190745a85582..59a9d514400d 100644
--- a/pkgs/development/python-modules/dask/default.nix
+++ b/pkgs/development/python-modules/dask/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
   util-linux,
 
   # build-system
@@ -44,14 +43,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dask";
-  version = "2026.8.0";
+  version = "2026.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dask";
     repo = "dask";
     tag = finalAttrs.version;
-    hash = "sha256-DFPd46cBirwztmZJvRKS8u5qvYMEIWfy90QR2AeBu3c=";
+    hash = "sha256-WqpGzzFwXGSrUJMPlF3lUpBQVfSLNwYF3tEtW+UTaQA=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
@@ -136,10 +135,6 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # RuntimeWarning: divide by zero encountered in det
     "test_array_notimpl_function_dask"
-  ]
-  ++ lib.optionals (pythonAtLeast "3.14") [
-    # https://github.com/dask/dask/issues/12042
-    "test_multiple_repartition_partition_size"
   ];
 
   __darwinAllowLocalNetworking = true;
