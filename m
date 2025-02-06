From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] cudaPackages.cudnn: brokenConditions -> badPlatformsConditions
Date: Thu, 06 Feb 2025 06:37:35 +0000
Message-ID: <379768.patch.85f364864d39@nixpkgs.nixlore.dev>
In-Reply-To: <379768@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768/commits/85f364864d390803e8da32a89026b08fe7238be5
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/cudnn/fixup.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/cudnn/fixup.nix b/pkgs/development/cuda-modules/cudnn/fixup.nix
index 183f38cfd4cf..7262f5baf622 100644
--- a/pkgs/development/cuda-modules/cudnn/fixup.nix
+++ b/pkgs/development/cuda-modules/cudnn/fixup.nix
@@ -20,13 +20,13 @@ finalAttrs: prevAttrs: {
   src = fetchurl { inherit (package) url hash; };
 
   # Useful for inspecting why something went wrong.
-  brokenConditions =
+  badPlatformsConditions =
     let
       cudaTooOld = strings.versionOlder cudaVersion package.minCudaVersion;
       cudaTooNew =
         (package.maxCudaVersion != null) && strings.versionOlder package.maxCudaVersion cudaVersion;
     in
-    prevAttrs.brokenConditions
+    prevAttrs.badPlatformsConditions
     // {
       "CUDA version is too old" = cudaTooOld;
       "CUDA version is too new" = cudaTooNew;
