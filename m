From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xawtv: Fix compilation with gcc 14.2
Date: Wed, 08 Jan 2025 14:20:01 +0000
Message-ID: <372151.patch.e169c384f516@nixpkgs.nixlore.dev>
In-Reply-To: <372151@nixpkgs.nixlore.dev>
References: <372151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372151/commits/e169c384f516ad98afb1cd76543c50812d4e8545
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xawtv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xa/xawtv/package.nix b/pkgs/by-name/xa/xawtv/package.nix
index 3a4da5eb0eaa..5486b7b6e261 100644
--- a/pkgs/by-name/xa/xawtv/package.nix
+++ b/pkgs/by-name/xa/xawtv/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation rec {
     ./0001-Fix-build-for-glibc-2.32.patch
   ];
 
+  NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+
   buildInputs = [
     ncurses
     libjpeg
