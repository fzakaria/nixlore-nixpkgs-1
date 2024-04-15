From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libtorch: aliase for python3Packges.torch
Date: Mon, 15 Apr 2024 20:36:07 +0000
Message-ID: <304361.patch.d8be5cf69755@nixpkgs.nixlore.dev>
In-Reply-To: <304361@nixpkgs.nixlore.dev>
References: <304361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304361/commits/d8be5cf69755b21ff16929053f655ed3414f3ff8
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc561f15417a..293daec4b13c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4359,6 +4359,8 @@ with pkgs;
 
   libtensorflow = python3.pkgs.tensorflow.libtensorflow;
 
+  libtorch = with python3Packages; toPythonApplication torch;
+
   libtorch-bin = callPackage ../development/libraries/science/math/libtorch/bin.nix {
     inherit (config) cudaSupport;
   };
