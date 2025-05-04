From: "Cole Stowell" <cole@stowell.pro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverbullet: 0.9.4 -> 0.10.4
Date: Sun, 04 May 2025 21:54:21 +0000
Message-ID: <404224.patch.eab686059d9d@nixpkgs.nixlore.dev>
In-Reply-To: <404224@nixpkgs.nixlore.dev>
References: <404224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404224/commits/eab686059d9d161213befaad81c1791fa4c5ea25
X-GitHub-Login: costowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silverbullet/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
index cb922196656c..cee8ac9ed588 100644
--- a/pkgs/by-name/si/silverbullet/package.nix
+++ b/pkgs/by-name/si/silverbullet/package.nix
@@ -8,11 +8,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "silverbullet";
-  version = "0.9.4";
+  version = "0.10.4";
 
   src = fetchurl {
     url = "https://github.com/silverbulletmd/silverbullet/releases/download/${finalAttrs.version}/silverbullet.js";
-    hash = "sha256-J0fy1e/ObpujBNSRKA55oU30kXNfus+5P2ebggEN6Dw=";
+    hash = "sha256-ko1zXfvn0rVY+lp9zTZ71BL41h7AOazooBVeqELP3Ps=";
   };
 
   dontUnpack = true;
@@ -21,10 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/{bin,lib}
+    mkdir -p $out/{bin,lib/cache}
     cp $src $out/lib/silverbullet.js
     makeWrapper ${lib.getExe deno} $out/bin/silverbullet \
         --set DENO_NO_UPDATE_CHECK "1" \
+        --set DENO_DIR "/tmp/silverbullet_deno_cache" \
         --add-flags "run -A --unstable-kv --unstable-worker-options ${placeholder "out"}/lib/silverbullet.js"
     runHook postInstall
   '';
