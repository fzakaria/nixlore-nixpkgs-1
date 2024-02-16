From: "Vincent Lafeychine" <vincent.lafeychine@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mkCoqDerivation: Add --display=short build flag
Date: Fri, 16 Feb 2024 18:30:46 +0000
Message-ID: <289351.patch.3cdf47260b04@nixpkgs.nixlore.dev>
In-Reply-To: <289351@nixpkgs.nixlore.dev>
References: <289351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289351/commits/3cdf47260b0497da49b82f959d33f2d739a0475b
X-GitHub-Login: lafeychine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/coq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/coq/default.nix b/pkgs/build-support/coq/default.nix
index eb045ddf6865..4956ee0594fc 100644
--- a/pkgs/build-support/coq/default.nix
+++ b/pkgs/build-support/coq/default.nix
@@ -110,7 +110,7 @@ stdenv.mkDerivation (removeAttrs ({
 // (optionalAttrs useDune {
   buildPhase = ''
     runHook preBuild
-    dune build -p ${opam-name} ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+    dune build --display=short -p ${opam-name} ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
     runHook postBuild
   '';
   installPhase = ''
