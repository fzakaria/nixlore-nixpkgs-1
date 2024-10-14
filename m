From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] fclones-gui: remove absolute path in desktop entry
Date: Mon, 14 Oct 2024 19:07:17 +0000
Message-ID: <348601.patch.cddcb797a328@nixpkgs.nixlore.dev>
In-Reply-To: <348601@nixpkgs.nixlore.dev>
References: <348601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348601/commits/cddcb797a3287aab52da11407f81dadaa08d9f79
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/tools/misc/fclones/gui.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/fclones/gui.nix b/pkgs/tools/misc/fclones/gui.nix
index bf010cfa798e..e5e611336439 100644
--- a/pkgs/tools/misc/fclones/gui.nix
+++ b/pkgs/tools/misc/fclones/gui.nix
@@ -38,7 +38,6 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     substituteInPlace snap/gui/fclones-gui.desktop \
-      --replace Exec=fclones-gui Exec=$out/bin/fclones-gui \
       --replace 'Icon=''${SNAP}/meta/gui/fclones-gui.png' Icon=fclones-gui
 
     install -Dm444 snap/gui/fclones-gui.desktop -t $out/share/applications
