From: "Jeshua Lin" <jeslinmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] convert .fnt to .psf
Date: Thu, 04 Apr 2024 05:13:12 +0000
Message-ID: <301440.patch.df9024beeeb8@nixpkgs.nixlore.dev>
In-Reply-To: <301440@nixpkgs.nixlore.dev>
References: <301440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301440/commits/df9024beeeb8530bb512b2fa774278824f0077e4
X-GitHub-Login: jeslinmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/cozette/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
index 76562d5629f1..24d294570296 100644
--- a/pkgs/data/fonts/cozette/default.nix
+++ b/pkgs/data/fonts/cozette/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenvNoCC, fetchzip }:
+{ lib, stdenvNoCC, fetchzip, psftools }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "cozette";
@@ -9,6 +9,8 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-v1UWrVx1PnNPiFtMMy4kOkIe//iHxx0LOA4nHo95Zws=";
   };
 
+  buildInputs = [ psftools ];
+
   installPhase = ''
     runHook preInstall
 
@@ -20,6 +22,9 @@ stdenvNoCC.mkDerivation rec {
     install -Dm644 *.woff -t $out/share/fonts/woff
     install -Dm644 *.woff2 -t $out/share/fonts/woff2
 
+    for f in *.fnt; do fnt2psf $f $(basename -- $f .fnt).psf; done
+    install -Dm644 *.psf -t $out/share/fonts/misc
+
     runHook postInstall
   '';
 
