From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.dask-image: mark broken with NumPy v2
Date: Tue, 11 Feb 2025 04:22:38 +0000
Message-ID: <381062.patch.53b907033fc8@nixpkgs.nixlore.dev>
In-Reply-To: <381062@nixpkgs.nixlore.dev>
References: <381062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381062/commits/53b907033fc88930fcf57f2a49e61bcadc746baf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask-image/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dask-image/default.nix b/pkgs/development/python-modules/dask-image/default.nix
index a297902bc684..db107db895f0 100644
--- a/pkgs/development/python-modules/dask-image/default.nix
+++ b/pkgs/development/python-modules/dask-image/default.nix
@@ -49,6 +49,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "dask_image" ];
 
   meta = {
+    # https://github.com/dask/dask-image/issues/392
+    broken = lib.versionAtLeast numpy.version "2";
     description = "Distributed image processing";
     homepage = "https://github.com/dask/dask-image";
     license = lib.licenses.bsdOriginal;
