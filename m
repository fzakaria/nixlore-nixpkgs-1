From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pre-commit: unbreak darwin
Date: Fri, 06 Jun 2025 16:22:26 +0000
Message-ID: <414549.patch.1e6cf3ce4fb4@nixpkgs.nixlore.dev>
In-Reply-To: <414549@nixpkgs.nixlore.dev>
References: <414549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414549/commits/1e6cf3ce4fb45a9d4ca422b45043e78189f66489
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pre-commit/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 1e0791e70f16..a6ce5d508873 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -12,12 +12,14 @@
   perl,
   cabal-install,
   julia,
+  julia-bin,
   pre-commit,
 }:
 
 with python3Packages;
 let
   i686Linux = stdenv.buildPlatform.system == "i686-linux";
+  julia' = if lib.meta.availableOn stdenv.hostPlatform julia then julia else julia-bin;
 in
 buildPythonApplication rec {
   pname = "pre-commit";
@@ -61,7 +63,7 @@ buildPythonApplication rec {
       pytestCheckHook
       re-assert
       cabal-install
-      julia
+      julia'
     ]
     ++ lib.optionals (!i686Linux) [
       # coursier can be moved back to the main nativeCheckInputs list once we’re able to bootstrap a
