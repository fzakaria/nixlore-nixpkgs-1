From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cudaPackages.{fabricmanager,imex}: add zlib to buildInputs
Date: Wed, 26 Mar 2025 18:21:18 +0000
Message-ID: <393451.patch.3301cae442ff@nixpkgs.nixlore.dev>
In-Reply-To: <393451@nixpkgs.nixlore.dev>
References: <393451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393451/commits/3301cae442ffe1655c76b0c71b1f9dd10992bcf0
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/cuda/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index 6c234265c49e..57975957375e 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -296,6 +296,10 @@ filterAndCreateOverrides {
 
   cuda_sanitizer_api = _: _: { outputs = [ "out" ]; };
 
+  fabricmanager = { zlib }: prevAttrs: { buildInputs = prevAttrs.buildInputs ++ [ zlib ]; };
+
+  imex = { zlib }: prevAttrs: { buildInputs = prevAttrs.buildInputs ++ [ zlib ]; };
+
   nsight_compute =
     {
       lib,
