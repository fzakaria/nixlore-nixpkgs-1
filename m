From: "Thomas Watson" <twatson52@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] micropython: use Nix make infra and build in parallel
Date: Wed, 21 Aug 2024 02:18:30 +0000
Message-ID: <336217.patch.d3b08d1bd0c0@nixpkgs.nixlore.dev>
In-Reply-To: <336217@nixpkgs.nixlore.dev>
References: <336217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336217/commits/d3b08d1bd0c0b3fd81e847f64458b55810a6ed01
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/micropython/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/micropython/default.nix b/pkgs/development/interpreters/micropython/default.nix
index 6437e942ae34..b80038ff28f8 100644
--- a/pkgs/development/interpreters/micropython/default.nix
+++ b/pkgs/development/interpreters/micropython/default.nix
@@ -23,12 +23,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libffi readline ];
 
-  buildPhase = ''
-    runHook preBuild
-    make -C mpy-cross
-    make -C ports/unix
-    runHook postBuild
-  '';
+  makeFlags = [ "-C" "ports/unix" ]; # also builds mpy-cross
+
+  enableParallelBuilding = true;
 
   doCheck = true;
 
