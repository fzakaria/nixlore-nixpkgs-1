From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gromacs: require single precssion when building with CUDA
Date: Thu, 22 Feb 2024 16:51:13 +0000
Message-ID: <290665.patch.f6616d2e3a8d@nixpkgs.nixlore.dev>
In-Reply-To: <290665@nixpkgs.nixlore.dev>
References: <290665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290665/commits/f6616d2e3a8d16a7868de2b7c540b7ad6b4b8fcc
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/molecular-dynamics/gromacs/default.nix            | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
index c05e79eebcdf..fe4d965b7778 100644
--- a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
+++ b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
@@ -19,6 +19,10 @@
 , cpuAcceleration ? null
 }:
 
+
+# CUDA is only implemented for single precission
+assert enableCuda -> singlePrec;
+
 let
   inherit (cudaPackages.cudaFlags) cudaCapabilities dropDot;
 
