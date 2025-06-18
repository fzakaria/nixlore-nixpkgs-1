From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newsboat: fix build
Date: Wed, 18 Jun 2025 15:35:29 +0000
Message-ID: <417892.patch.be38c4590932@nixpkgs.nixlore.dev>
In-Reply-To: <417892@nixpkgs.nixlore.dev>
References: <417892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417892/commits/be38c4590932c739d823b5c895507070ed894e7d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newsboat/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/newsboat/package.nix b/pkgs/by-name/ne/newsboat/package.nix
index 8e9d82719ffd..c720e4225cef 100644
--- a/pkgs/by-name/ne/newsboat/package.nix
+++ b/pkgs/by-name/ne/newsboat/package.nix
@@ -63,6 +63,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       gettext
     ];
 
+  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=deprecated-declarations" ];
+
   postBuild = ''
     make -j $NIX_BUILD_CORES prefix="$out"
   '';
