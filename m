From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] mmseqs2: enable neon on aarch64
Date: Thu, 05 Dec 2024 10:50:27 +0000
Message-ID: <362040.patch.8161f18b42ab@nixpkgs.nixlore.dev>
In-Reply-To: <362040@nixpkgs.nixlore.dev>
References: <362040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362040/commits/8161f18b42abc290c599462a8899b826661c0ad7
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/mmseqs2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/biology/mmseqs2/default.nix b/pkgs/applications/science/biology/mmseqs2/default.nix
index 331d436784c5..576ba0599174 100644
--- a/pkgs/applications/science/biology/mmseqs2/default.nix
+++ b/pkgs/applications/science/biology/mmseqs2/default.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "HAVE_SSE4_1" enableSse4_1)
       (lib.cmakeBool "HAVE_MPI" enableMpi)
       (lib.cmakeBool "USE_SYSTEM_ZSTD" true)
+      (lib.cmakeBool "HAVE_ARM8" stdenv.hostPlatform.isAarch64)
     ]
     ++ lib.optionals cudaSupport [
       (lib.cmakeBool "ENABLE_CUDA" true)
