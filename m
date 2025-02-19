From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/27] python3Packages.napari: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:58:56 +0000
Message-ID: <383487.patch.60efacfe5b74@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/60efacfe5b74f9bf87ba5121e284957d2321c6ba
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/development/python-modules/napari/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
index e68941e7d37d..29cdab78a4d7 100644
--- a/pkgs/development/python-modules/napari/default.nix
+++ b/pkgs/development/python-modules/napari/default.nix
@@ -99,8 +99,6 @@ mkDerivationWith buildPythonPackage rec {
     wrapt
   ] ++ dask.optional-dependencies.array;
 
-  dontUseSetuptoolsCheck = true;
-
   postFixup = ''
     wrapQtApp $out/bin/napari
   '';
