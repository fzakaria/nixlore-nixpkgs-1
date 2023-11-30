From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rzip: fix clang build
Date: Thu, 30 Nov 2023 02:32:38 +0000
Message-ID: <271091.patch.31f6156e76c3@nixpkgs.nixlore.dev>
In-Reply-To: <271091@nixpkgs.nixlore.dev>
References: <271091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271091/commits/31f6156e76c318fa5f693616fcd05637874f2296
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45f4341f16cee78b9cf6dd292a57bb40052fd9f7)
---
 pkgs/tools/compression/rzip/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/compression/rzip/default.nix b/pkgs/tools/compression/rzip/default.nix
index 24f59d25a91f..3d744dfa35fd 100644
--- a/pkgs/tools/compression/rzip/default.nix
+++ b/pkgs/tools/compression/rzip/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-int";
+
   meta = with lib; {
     homepage = "https://rzip.samba.org/";
     description = "Compression program";
