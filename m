From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.numpy-groupies: remove broken updateScript
Date: Mon, 12 Aug 2024 08:23:51 +0000
Message-ID: <334084.patch.84fc8e02b4ca@nixpkgs.nixlore.dev>
In-Reply-To: <334084@nixpkgs.nixlore.dev>
References: <334084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334084/commits/84fc8e02b4caf7efd5d2752a5eb8b1426a8de919
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python package has an updateScript by default, and in most simple
cases, we don't need to add it.
---
 pkgs/development/python-modules/numpy-groupies/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/numpy-groupies/default.nix b/pkgs/development/python-modules/numpy-groupies/default.nix
index e09ce3abb7ba..73d56a69305b 100644
--- a/pkgs/development/python-modules/numpy-groupies/default.nix
+++ b/pkgs/development/python-modules/numpy-groupies/default.nix
@@ -8,7 +8,6 @@
   numpy,
   numba,
   pandas,
-  gitUpdater,
 }:
 
 buildPythonPackage rec {
@@ -38,8 +37,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "numpy_groupies" ];
 
-  passthru.updateScript = gitUpdater { tagPrefix = "v"; };
-
   meta = with lib; {
     homepage = "https://github.com/ml31415/numpy-groupies";
     changelog = "https://github.com/ml31415/numpy-groupies/releases/tag/v${version}";
