From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/71] python3Packages.jaxlib-bin: pin the most recent supported CUDA
Date: Tue, 23 Apr 2024 03:54:24 +0000
Message-ID: <306172.patch.629cfa803dbd@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/629cfa803dbd14b0464b9e89f85c98da2acc3ed8
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bd6f6e29e05b..4b92a253fa37 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6304,6 +6304,8 @@ self: super: with self; {
 
   jaxlib-bin = callPackage ../development/python-modules/jaxlib/bin.nix {
     inherit (pkgs.config) cudaSupport;
+    # NOTE: Most recently supported version of CUDA is 12.2.
+    cudaPackages = pkgs.cudaPackages_12_2;
   };
 
   jaxlib-build = callPackage ../development/python-modules/jaxlib rec {
