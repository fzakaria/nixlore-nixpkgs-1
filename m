From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elpa: disable tests, when bulding with CUDA
Date: Tue, 24 Oct 2023 16:05:48 +0000
Message-ID: <263174.patch.3f31d4b11be5@nixpkgs.nixlore.dev>
In-Reply-To: <263174@nixpkgs.nixlore.dev>
References: <263174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263174/commits/3f31d4b11be5975b303d66a3d75605793901fb8e
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CUDA tests will not run in the sandbox or in absence of a GPU
---
 pkgs/development/libraries/elpa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/elpa/default.nix b/pkgs/development/libraries/elpa/default.nix
index 810e04d3a377..0967ba113f8d 100644
--- a/pkgs/development/libraries/elpa/default.nix
+++ b/pkgs/development/libraries/elpa/default.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  doCheck = true;
+  doCheck = !enableCuda;
 
   nativeCheckInputs = [ mpiCheckPhaseHook openssh ];
   preCheck = ''
