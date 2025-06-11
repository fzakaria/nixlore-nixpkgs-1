From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fractal: fix build for new glycinPathsPatch
Date: Wed, 11 Jun 2025 15:50:09 +0000
Message-ID: <415883.patch.6e8999bdfb53@nixpkgs.nixlore.dev>
In-Reply-To: <415883@nixpkgs.nixlore.dev>
References: <415883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415883/commits/6e8999bdfb5379f45fd5ca4242c2a53d1fe2e38c
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fractal/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/fractal/package.nix b/pkgs/by-name/fr/fractal/package.nix
index 29dd523723e3..152edeaef752 100644
--- a/pkgs/by-name/fr/fractal/package.nix
+++ b/pkgs/by-name/fr/fractal/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
   # We should eventually use a cargo vendor patch hook instead
   preConfigure = ''
     pushd ../$(stripHash $cargoDeps)/glycin-2.*
-      patch -p3 < ${glycin-loaders.passthru.glycinPathsPatch}
+      patch -p2 < ${glycin-loaders.passthru.glycinPathsPatch}
     popd
   '';
 
