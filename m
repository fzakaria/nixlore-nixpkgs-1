From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] release-cuda: fix job names
Date: Thu, 06 Feb 2025 06:37:29 +0000
Message-ID: <379768.patch.a8e9088d1a95@nixpkgs.nixlore.dev>
In-Reply-To: <379768@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768/commits/a8e9088d1a95b24f3e9557b44f4b1ddaa48ba609
X-GitHub-Login: ruro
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
