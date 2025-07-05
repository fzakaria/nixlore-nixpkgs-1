From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.clang: enable structured attrs
Date: Sat, 05 Jul 2025 00:08:50 +0000
Message-ID: <422564.patch.2175bbb7be77@nixpkgs.nixlore.dev>
In-Reply-To: <422564@nixpkgs.nixlore.dev>
References: <422564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422564/commits/2175bbb7be77baabcc37ca56f82972ba5e2261b3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build with the new debuginfo changes.
---
 pkgs/development/rocm-modules/6/llvm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
index c4174805684c..5137dbc8180b 100644
--- a/pkgs/development/rocm-modules/6/llvm/default.nix
+++ b/pkgs/development/rocm-modules/6/llvm/default.nix
@@ -348,6 +348,8 @@ rec {
           };
           # Ensure we don't leak refs to compiler that was used to bootstrap this LLVM
           disallowedReferences = (old.disallowedReferences or [ ]) ++ disallowedRefsForToolchain;
+          # Enable structured attrs for separateDebugInfo, because it is required with disallowedReferences set
+          __structuredAttrs = true;
           requiredSystemFeatures = (old.requiredSystemFeatures or [ ]) ++ [ "big-parallel" ];
           # https://github.com/llvm/llvm-project/blob/6976deebafa8e7de993ce159aa6b82c0e7089313/clang/cmake/caches/DistributionExample-stage2.cmake#L9-L11
           cmakeFlags =
