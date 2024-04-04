From: "Jeshua Lin" <jeslinmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] save psf font in consolefonts instead
Date: Thu, 04 Apr 2024 05:13:13 +0000
Message-ID: <301440.patch.01dac7c62c87@nixpkgs.nixlore.dev>
In-Reply-To: <301440@nixpkgs.nixlore.dev>
References: <301440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301440/commits/01dac7c62c870fd7273bf66f908fae4056c322ee
X-GitHub-Login: jeslinmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Kenichi Kamiya <kachick1@gmail.com>
---
 pkgs/data/fonts/cozette/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
index 24d294570296..b2c0becbf61a 100644
--- a/pkgs/data/fonts/cozette/default.nix
+++ b/pkgs/data/fonts/cozette/default.nix
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation rec {
     install -Dm644 *.woff2 -t $out/share/fonts/woff2
 
     for f in *.fnt; do fnt2psf $f $(basename -- $f .fnt).psf; done
-    install -Dm644 *.psf -t $out/share/fonts/misc
+    install -Dm644 *.psf -t $out/share/consolefonts
 
     runHook postInstall
   '';
