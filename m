From: "Aaron VerDow" <aaron@verdow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numworks-epsilon: do not package build dependencies
Date: Sat, 31 May 2025 23:29:46 +0000
Message-ID: <412784.patch.1b242d7ba56e@nixpkgs.nixlore.dev>
In-Reply-To: <412784@nixpkgs.nixlore.dev>
References: <412784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412784/commits/1b242d7ba56ed93cf30941c5fdffeef30166542b
X-GitHub-Login: AaronVerDow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numworks-epsilon/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/numworks-epsilon/package.nix b/pkgs/by-name/nu/numworks-epsilon/package.nix
index 4280eb9ab4f8..ffb92658150c 100644
--- a/pkgs/by-name/nu/numworks-epsilon/package.nix
+++ b/pkgs/by-name/nu/numworks-epsilon/package.nix
@@ -49,9 +49,8 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mv ./output/release/simulator/linux/{epsilon.bin,epsilon}
     mkdir -p $out/bin
-    cp -r ./output/release/simulator/linux/* $out/bin/
+    cp ./output/release/simulator/linux/epsilon.bin $out/bin/epsilon
 
     # Build the logo
     assets="$src/ion/src/simulator/assets"
