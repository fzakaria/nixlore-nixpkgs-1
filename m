From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] lib/licenses: ensure redist&non-redist cuda have different shortNames
Date: Tue, 13 May 2025 12:01:40 +0000
Message-ID: <406740.patch.3693b2e20fa6@nixpkgs.nixlore.dev>
In-Reply-To: <406740@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740/commits/3693b2e20fa61a110fa6ea2de9b55557b7f12109
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 38fb12d2a887..1b8e34eaa4e3 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1037,6 +1037,8 @@ lib.mapAttrs mkLicense (
     };
 
     nvidiaCuda = {
+      # Nixpkgs used this name historically, but, if you are to change it,
+      # please ensure shortName is different from that of the redistributable version.
       shortName = "CUDA EULA";
       fullName = "CUDA Toolkit End User License Agreement (EULA)";
       url = "https://docs.nvidia.com/cuda/eula/index.html#cuda-toolkit-supplement-license-agreement";
@@ -1044,9 +1046,14 @@ lib.mapAttrs mkLicense (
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
