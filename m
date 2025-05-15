From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib/licenses: ensure redist&non-redist cuda have different shortNames
Date: Thu, 15 May 2025 02:44:09 +0000
Message-ID: <407233.patch.2234ab1aa49d@nixpkgs.nixlore.dev>
In-Reply-To: <407233@nixpkgs.nixlore.dev>
References: <407233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407233/commits/2234ab1aa49dee4d45f35826c447c3acc64d119b
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 2aa16bc0f305..a8f0a5741c00 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1032,6 +1032,8 @@ lib.mapAttrs mkLicense (
     };
 
     nvidiaCuda = {
+      # Nixpkgs used this name historically, but, if you are to change it,
+      # please ensure shortName is different from that of the redistributable version.
       shortName = "CUDA EULA";
       fullName = "CUDA Toolkit End User License Agreement (EULA)";
       url = "https://docs.nvidia.com/cuda/eula/index.html#cuda-toolkit-supplement-license-agreement";
@@ -1039,9 +1041,14 @@ lib.mapAttrs mkLicense (
     };
 
     nvidiaCudaRedist = {
-      shortName = "CUDA EULA";
+      shortName = "CUDA Toolkit"; # As per .json manifests
       fullName = "CUDA Toolkit End User License Agreement (EULA)";
-      url = "https://docs.nvidia.com/cuda/eula/index.html#cuda-toolkit-supplement-license-agreement";
+      # At the time of writing (May 2025) it's the same text as `nvidiaCuda`,
+      # but (1) it may change in future, and (2) we're referring not to the text
+      # but to the service providing the license.
+      # There's a copy of the same license in each component's directory, e.g. cudart below.
+      # Note `cudaPackages` automatically replace this `url` for each package based on metadata published upstream:
+      url = "https://developer.download.nvidia.com/compute/cuda/redist/cuda_cudart/LICENSE.txt";
       free = false;
       redistributable = true;
     };
