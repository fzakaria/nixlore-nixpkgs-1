From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geopandas: re-enable darwin tests
Date: Tue, 08 Jul 2025 19:14:27 +0000
Message-ID: <423571.patch.b702ea41f5c5@nixpkgs.nixlore.dev>
In-Reply-To: <423571@nixpkgs.nixlore.dev>
References: <423571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423571/commits/b702ea41f5c533a7d70c07b72f9d73648c6df520
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geopandas/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/geopandas/default.nix b/pkgs/development/python-modules/geopandas/default.nix
index 5c0c72b16c3c..9db72576f3d2 100644
--- a/pkgs/development/python-modules/geopandas/default.nix
+++ b/pkgs/development/python-modules/geopandas/default.nix
@@ -85,8 +85,6 @@ buildPythonPackage rec {
     rtree
   ] ++ optional-dependencies.all;
 
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
   preCheck = ''
     export HOME=$(mktemp -d);
   '';
