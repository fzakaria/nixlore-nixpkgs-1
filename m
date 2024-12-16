From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.wrf-python: mark broken
Date: Mon, 16 Dec 2024 04:00:39 +0000
Message-ID: <365487.patch.bf6730519ed4@nixpkgs.nixlore.dev>
In-Reply-To: <365487@nixpkgs.nixlore.dev>
References: <365487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365487/commits/bf6730519ed464be4d4bb9a54eefb8010d29a6e2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9b8198350ad1ee72500972b1e6c38f34b174abb9)
---
 pkgs/development/python-modules/wrf-python/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/wrf-python/default.nix b/pkgs/development/python-modules/wrf-python/default.nix
index fded65e33a4b..b9460e33278a 100644
--- a/pkgs/development/python-modules/wrf-python/default.nix
+++ b/pkgs/development/python-modules/wrf-python/default.nix
@@ -49,6 +49,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "wrf" ];
 
   meta = with lib; {
+    # `ModuleNotFoundError: No module named 'distutils.msvccompiler'` on Python 3.11
+    # `ModuleNotFoundError: No module named 'numpy.distutils'` on Python 3.12
+    broken = true;
     description = "WRF postprocessing library for Python";
     homepage = "http://wrf-python.rtfd.org";
     license = licenses.asl20;
