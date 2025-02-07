From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.zarr: skip bulk update
Date: Fri, 07 Feb 2025 05:53:14 +0000
Message-ID: <380002.patch.9dd84caa6e8b@nixpkgs.nixlore.dev>
In-Reply-To: <380002@nixpkgs.nixlore.dev>
References: <380002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380002/commits/9dd84caa6e8be94074fdd3919cf29598a47be7c4
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zarr/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
index cc38c78b3c48..d7d232ebf2bd 100644
--- a/pkgs/development/python-modules/zarr/default.nix
+++ b/pkgs/development/python-modules/zarr/default.nix
@@ -46,6 +46,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "zarr" ];
 
+  # FIXME remove once zarr's reverse dependencies support v3
+  passthru.skipBulkUpdate = true;
+
   meta = {
     description = "Implementation of chunked, compressed, N-dimensional arrays for Python";
     homepage = "https://github.com/zarr-developers/zarr";
