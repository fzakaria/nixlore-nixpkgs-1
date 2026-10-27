From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/42] abaddon: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:25 +0000
Message-ID: <579597.patch.e81f3b84a860@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/e81f3b84a86010a74e77ff71689ed19819d880b0
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091925.2KJ1hmCNOKYMuIc0QTqZFtWK3oVxF24aKjnt8h3kkiM@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/ab/abaddon/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ab/abaddon/package.nix b/pkgs/by-name/ab/abaddon/package.nix
index a630b59c2bcc..a0475e37a7d8 100644
--- a/pkgs/by-name/ab/abaddon/package.nix
+++ b/pkgs/by-name/ab/abaddon/package.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/share/abaddon
     cp -r ../res/{css,res} $out/share/abaddon
+    install -Dm644 ../res/desktop/io.github.uowuo.abaddon.metainfo.xml -t $out/share/metainfo
     mkdir $out/bin
     cp abaddon $out/bin
     wrapProgram $out/bin/abaddon \
