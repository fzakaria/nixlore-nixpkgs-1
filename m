From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] release-cuda: fix job names
Date: Thu, 13 Mar 2025 03:19:35 +0000
Message-ID: <389421.patch.c65cd4fbaefc@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/c65cd4fbaefc03f963b033a7b0d3e9f81e46dc57
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename the jobs from cudaPackages*.cudaPackages*.blah to just
cudaPackages*.blah so that they match the nixpkgs attribute paths.
---
 pkgs/top-level/release-cuda.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index a7f4d481b013..aa3aa3a0f4ec 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -70,7 +70,7 @@ let
 
   # Package sets to evaluate whole
   packageSets = builtins.filter (lib.strings.hasPrefix "cudaPackages") (builtins.attrNames pkgs);
-  evalPackageSet = pset: mapTestOn { ${pset} = packagePlatforms pkgs.${pset}; };
+  evalPackageSet = pset: packagePlatforms pkgs.${pset};
 
   jobs =
     mapTestOn {
@@ -159,6 +159,6 @@ let
         vllm = linux;
       };
     }
-    // (lib.genAttrs packageSets evalPackageSet);
+    // mapTestOn (lib.genAttrs packageSets evalPackageSet);
 in
 jobs
