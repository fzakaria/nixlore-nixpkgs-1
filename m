From: "Vincent Lafeychine" <vincent.lafeychine@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildOcaml: Add --display=short build flag
Date: Fri, 16 Feb 2024 18:30:45 +0000
Message-ID: <289351.patch.bfcf363ab9a3@nixpkgs.nixlore.dev>
In-Reply-To: <289351@nixpkgs.nixlore.dev>
References: <289351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289351/commits/bfcf363ab9a3e8a56e2520ea736259b6c0e1f233
X-GitHub-Login: lafeychine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/ocaml/dune.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index 972244f80b0a..514348a43265 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation ({
 
   buildPhase = ''
     runHook preBuild
-    dune build -p ${pname} ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+    dune build --display=short -p ${pname} ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
     runHook postBuild
   '';
   checkPhase = ''
