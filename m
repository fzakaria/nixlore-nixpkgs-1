From: "Kimberly McCarty" <kimberly.mccarty@onepeloton.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waveterm: fix running waveterm from command line like with nixpkgs#waveterm
Date: Thu, 27 Mar 2025 15:03:21 +0000
Message-ID: <393754.patch.b22ff3a326fa@nixpkgs.nixlore.dev>
In-Reply-To: <393754@nixpkgs.nixlore.dev>
References: <393754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393754/commits/b22ff3a326fa54914b2003d5865c037a67a1a3ae
X-GitHub-Login: mccartykim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waveterm/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index e750a8f29ca6..caa66c20242e 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -149,6 +149,7 @@ let
 
     nativeBuildInputs = [
       unzip
+      makeWrapper
     ];
 
     installPhase = ''
@@ -156,6 +157,9 @@ let
 
       mkdir -p $out/Applications
       cp -r . "$out/Applications/Wave.app"
+      for bin in $out/Applications/Wave.app/Contents/MacOS/*; do
+        makeWrapper $bin "$out/bin/$(basename $bin)"
+      done
 
       runHook postInstall
     '';
