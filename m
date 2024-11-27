From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages/cupy: Use cuda stdenv
Date: Wed, 27 Nov 2024 18:48:10 +0000
Message-ID: <359647.patch.bcbc451147e0@nixpkgs.nixlore.dev>
In-Reply-To: <359647@nixpkgs.nixlore.dev>
References: <359647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359647/commits/bcbc451147e07e51bf3ca5fee630d65ac2a99600
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously we used the vanilla `stdenv` which uses a `gcc` incompatible
with `nvcc`.

See #321572.
---
 pkgs/development/python-modules/cupy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index dbc4735aa279..b00af9c6c811 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -47,6 +47,8 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
+  stdenv = cudaPackages.backendStdenv;
+
   src = fetchFromGitHub {
     owner = "cupy";
     repo = "cupy";
