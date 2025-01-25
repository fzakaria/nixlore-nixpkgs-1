From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcpdump: always depend on pkg-config
Date: Sat, 25 Jan 2025 12:54:01 +0000
Message-ID: <376693.patch.d200680ecdc0@nixpkgs.nixlore.dev>
In-Reply-To: <376693@nixpkgs.nixlore.dev>
References: <376693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376693/commits/d200680ecdc09179b0de2a1c62351c5c2ddc49b6
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes pkgsCross.armv7l-hf-multiplatform.pkgsStatic.tcpdump

Change-Id: Ib41362871dd11e091ab0868b2949a55d7b6244f3
---
 pkgs/by-name/tc/tcpdump/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tc/tcpdump/package.nix b/pkgs/by-name/tc/tcpdump/package.nix
index 4c46ced1dec5..a52df1bb054d 100644
--- a/pkgs/by-name/tc/tcpdump/package.nix
+++ b/pkgs/by-name/tc/tcpdump/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     patchShebangs tests
   '';
 
-  nativeBuildInputs = lib.optional (stdenv.hostPlatform.isStatic) [ pkg-config ];
+  nativeBuildInputs = [ pkg-config ];
 
   nativeCheckInputs = [ perl ];
 
