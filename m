From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] catboost: downgrade to cudaPackages_11 because of unsupported architectures (compute_35)
Date: Mon, 04 Dec 2023 15:27:47 +0000
Message-ID: <272063.patch.5c2a368f87f0@nixpkgs.nixlore.dev>
In-Reply-To: <272063@nixpkgs.nixlore.dev>
References: <272063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272063/commits/5c2a368f87f0f3b0585255aaa5a2d1547da4c29c
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7ee7c01292b..65bb876dd6fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20776,6 +20776,9 @@ with pkgs;
     # catboost requires clang 12+ for build
     # after bumping the default version of llvm, check for compatibility with the cuda backend and pin it.
     inherit (llvmPackages_12) stdenv;
+
+    # https://github.com/catboost/catboost/issues/2540
+    cudaPackages = cudaPackages_11;
   };
 
   ndn-cxx = callPackage ../development/libraries/ndn-cxx { };
