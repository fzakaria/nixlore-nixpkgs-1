From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixman: enable parallel building
Date: Wed, 20 Dec 2023 16:27:43 +0000
Message-ID: <275680.patch.cd9f4f72c35c@nixpkgs.nixlore.dev>
In-Reply-To: <275680@nixpkgs.nixlore.dev>
References: <275680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275680/commits/cd9f4f72c35c71863cb8bb08d40e720517b27292
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at -j64.
---
 pkgs/development/libraries/pixman/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/pixman/default.nix b/pkgs/development/libraries/pixman/default.nix
index 76ec2244c833..8bc8934d9561 100644
--- a/pkgs/development/libraries/pixman/default.nix
+++ b/pkgs/development/libraries/pixman/default.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
     export OMP_NUM_THREADS=$((NIX_BUILD_CORES > 184 ? 184 : NIX_BUILD_CORES))
   '';
 
+  enableParallelBuilding = true;
+
   doCheck = true;
 
   postInstall = glib.flattenInclude;
