From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.uring: disable tests
Date: Mon, 13 Jan 2025 01:03:46 +0000
Message-ID: <373331.patch.500c19690b0f@nixpkgs.nixlore.dev>
In-Reply-To: <373331@nixpkgs.nixlore.dev>
References: <373331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373331/commits/500c19690b0f3c1cd918d1ea9620ffb093f590dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5da3849f3d86be445a27a1e0977f6e022ca0ae2a)
---
 pkgs/development/ocaml-modules/uring/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
index 344e85e73fc6..7ab261c06e12 100644
--- a/pkgs/development/ocaml-modules/uring/default.nix
+++ b/pkgs/development/ocaml-modules/uring/default.nix
@@ -38,7 +38,9 @@ buildDunePackage rec {
     mdx.bin
   ];
 
-  doCheck = true;
+  # Tests use io_uring, which is blocked by Lix's sandbox because it's
+  # opaque to seccomp.
+  doCheck = false;
 
   dontStrip = true;
 
