From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] local-ai: fix ARM build
Date: Mon, 27 Jan 2025 22:32:19 +0000
Message-ID: <377424.patch.c4a2699c28f9@nixpkgs.nixlore.dev>
In-Reply-To: <377424@nixpkgs.nixlore.dev>
References: <377424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377424/commits/c4a2699c28f914814a401d28939ee44e047ce4a3
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/local-ai/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
index 17a7aa5d6a84..e318a49b82ab 100644
--- a/pkgs/by-name/lo/local-ai/package.nix
+++ b/pkgs/by-name/lo/local-ai/package.nix
@@ -27,11 +27,11 @@
   # https://github.com/NixOS/rfcs/pull/169
 
   # CPU extensions
-  enable_avx ? true,
-  enable_avx2 ? true,
+  enable_avx ? stdenv.hostPlatform.avxSupport,
+  enable_avx2 ? stdenv.hostPlatform.avx2Support,
   enable_avx512 ? stdenv.hostPlatform.avx512Support,
-  enable_f16c ? true,
-  enable_fma ? true,
+  enable_f16c ? stdenv.hostPlatform.isx86_64, # TODO: figure out proper condition
+  enable_fma ? stdenv.hostPlatform.fmaSupport,
 
   with_openblas ? false,
   openblas,
