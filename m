From: "Ushitora Anqou" <ushitora@anqou.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgda: fix build with GCC 14
Date: Tue, 31 Dec 2024 06:01:41 +0000
Message-ID: <369576.patch.54412039d5fb@nixpkgs.nixlore.dev>
In-Reply-To: <369576@nixpkgs.nixlore.dev>
References: <369576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369576/commits/54412039d5fb353915ee62332f2c50a1d0d29061
X-GitHub-Login: ushitora-anqou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgda/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libgda/default.nix b/pkgs/development/libraries/libgda/default.nix
index cc0306810d5e..8de4af61686b 100644
--- a/pkgs/development/libraries/libgda/default.nix
+++ b/pkgs/development/libraries/libgda/default.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
     "--enable-system-sqlite=${if stdenv.hostPlatform.isDarwin then "no" else "yes"}"
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=incompatible-function-pointer-types";
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
 
   enableParallelBuilding = true;
 
