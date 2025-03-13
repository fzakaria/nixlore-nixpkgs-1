From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] cudaPackages.cudnn: brokenConditions -> badPlatformsConditions
Date: Thu, 13 Mar 2025 03:19:41 +0000
Message-ID: <389421.patch.2f1df69c6d27@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/2f1df69c6d271127fab5b1537cc600683d4aebbb
X-GitHub-Login: sandptel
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
