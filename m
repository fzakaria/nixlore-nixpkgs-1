From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-view-allocations: remove superfluous perl input
Date: Thu, 05 Sep 2024 14:25:17 +0000
Message-ID: <339811.patch.d96191de0b08@nixpkgs.nixlore.dev>
In-Reply-To: <339811@nixpkgs.nixlore.dev>
References: <339811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339811/commits/d96191de0b08e9704ce4d1a3d105e2d521b21eed
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hasn't been necessary since kubectl-view-allocations commit
0a2e061 ("➖ switch from openssl to rustls (like kube-rs 0.86)").
---
 .../networking/cluster/kubectl-view-allocations/default.nix     | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubectl-view-allocations/default.nix b/pkgs/applications/networking/cluster/kubectl-view-allocations/default.nix
index 4d67c3786bdd..25e11043252b 100644
--- a/pkgs/applications/networking/cluster/kubectl-view-allocations/default.nix
+++ b/pkgs/applications/networking/cluster/kubectl-view-allocations/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , rustPlatform
 , fetchFromGitHub
-, perl
 , Security ? null
 }:
 
@@ -25,7 +24,6 @@ rustPlatform.buildRustPackage rec {
     lockFile = ./Cargo.lock;
   };
 
-  nativeBuildInputs = [ perl ];
   buildInputs = lib.optionals stdenv.isDarwin [ Security ];
 
   meta = with lib; {
