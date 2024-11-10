From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.uring: disable tests
Date: Sun, 10 Nov 2024 21:13:33 +0000
Message-ID: <355069.patch.22dac0dc3d6a@nixpkgs.nixlore.dev>
In-Reply-To: <355069@nixpkgs.nixlore.dev>
References: <355069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355069/commits/22dac0dc3d6a0bb8553f7369c5e57f589ec17056
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/uring/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
index c78e794b8034..46867bf954d9 100644
--- a/pkgs/development/ocaml-modules/uring/default.nix
+++ b/pkgs/development/ocaml-modules/uring/default.nix
@@ -37,7 +37,9 @@ buildDunePackage rec {
     mdx.bin
   ];
 
-  doCheck = true;
+  # Tests use io_uring, which is blocked by Lix's sandbox because it's
+  # opaque to seccomp.
+  doCheck = false;
 
   dontStrip = true;
 
