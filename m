From: "Break Yang" <BreakDS@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/torch/bin.nix
Date: Wed, 29 May 2024 18:43:14 +0000
Message-ID: <315694.patch.1aaf139d422f@nixpkgs.nixlore.dev>
In-Reply-To: <315694@nixpkgs.nixlore.dev>
References: <315694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315694/commits/1aaf139d422f6b457dbff923f8c4db2e31db4616
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Someone <else@someonex.net>
---
 pkgs/development/python-modules/torch/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
index d19660b2717f..aab040499f9d 100644
--- a/pkgs/development/python-modules/torch/bin.nix
+++ b/pkgs/development/python-modules/torch/bin.nix
@@ -101,7 +101,7 @@ buildPythonPackage {
   #
   # This is a quick hack to add `libnvrtc` to the runpath so that torch can find
   # it when it is needed at runtime.
-  extraRunpaths = [ "${lib.getLib cudaPackages.cuda_nvrtc}/lib" ];
+  extraRunpaths = lib.optionals stdenv.hostPlatform.isLinux [ "${lib.getLib cudaPackages.cuda_nvrtc}/lib" ];
   postPhases = lib.optionals stdenv.isLinux [ "postPatchelfPhase" ];
   postPatchelfPhase = ''
     while IFS= read -r -d $'\0' elf ; do
