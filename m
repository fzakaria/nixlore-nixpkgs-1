From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] your_spotify: fix broken symlinks
Date: Sat, 15 Feb 2025 14:19:09 +0000
Message-ID: <382320.patch.1d868ace31b8@nixpkgs.nixlore.dev>
In-Reply-To: <382320@nixpkgs.nixlore.dev>
References: <382320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382320/commits/1d868ace31b89415ddd5b0316cac6e862519f5c0
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/your_spotify/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/yo/your_spotify/package.nix b/pkgs/by-name/yo/your_spotify/package.nix
index 9ab6e61af77b..6bd736ea2701 100644
--- a/pkgs/by-name/yo/your_spotify/package.nix
+++ b/pkgs/by-name/yo/your_spotify/package.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/share/your_spotify
     cp -r node_modules $out/share/your_spotify/node_modules
+    rm $out/share/your_spotify/node_modules/@your_spotify/{client,dev,server}
     cp -r ./apps/server/{lib,package.json} $out
     mkdir -p $out/bin
     makeWrapper ${lib.escapeShellArg (lib.getExe nodejs)} "$out/bin/your_spotify_migrate" \
