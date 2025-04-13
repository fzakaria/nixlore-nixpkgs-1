From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cuda_gdb: remove python39 related files
Date: Sun, 13 Apr 2025 02:58:13 +0000
Message-ID: <398268.patch.bc27118dc756@nixpkgs.nixlore.dev>
In-Reply-To: <398268@nixpkgs.nixlore.dev>
References: <398268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398268/commits/bc27118dc756edc5e2633f7a787878ae98b6b4cb
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/cuda/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index a8ccbff06aa9..46f5d506e6f2 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -188,6 +188,7 @@ filterAndCreateOverrides {
         # to avoid autopatchelf failing to find libpython3.8.so.
         + lib.optionalString (cudaAtLeast "12.5") ''
           find $bin -name '*python3.8*' -delete
+          find $bin -name '*python3.9*' -delete
         '';
     };
 
