From: "Manfred Gawlas" <103445310+pingponghero12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Refactored install phase
Date: Fri, 14 Feb 2025 14:09:34 +0000
Message-ID: <382059.patch.40b37bb42422@nixpkgs.nixlore.dev>
In-Reply-To: <382059@nixpkgs.nixlore.dev>
References: <382059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382059/commits/40b37bb424223613ffbe532fd13062f439ee49b7
X-GitHub-Login: pingponghero12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/by-name/pd/pdftms/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdftms/package.nix b/pkgs/by-name/pd/pdftms/package.nix
index b5bc82165f6e..0429bc89e80e 100644
--- a/pkgs/by-name/pd/pdftms/package.nix
+++ b/pkgs/by-name/pd/pdftms/package.nix
@@ -36,8 +36,7 @@ stdenv.mkDerivation {
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp build/pdftms $out/bin/
+    install -Dm755 build/pdftms -t $out/bin
   '';
 
   meta = with lib; {
