From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] auto-multiple-choice: add itself to PATH in the wrapper
Date: Mon, 15 Jan 2024 20:59:02 +0000
Message-ID: <281217.patch.b94b15151a2d@nixpkgs.nixlore.dev>
In-Reply-To: <281217@nixpkgs.nixlore.dev>
References: <281217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281217/commits/b94b15151a2d3c9ff8f13dad82fbd1f0d8354563
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

auto-multiple-choice (the GUI) needs to run subcommands of itself,
e.g., `auto-multiple-choice prepare ...` to work correctly. Until now,
for this to work, it was necessary to install auto-multiple-choice to
$PATH. Running it via e.g. `nix run` was not possible.

This commit changes that. It enables not only using `nix run`, but
also having multiple working AMC versions installed simultaneously.
---
 pkgs/applications/misc/auto-multiple-choice/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
index 4d1a80faf28f..80d007773769 100644
--- a/pkgs/applications/misc/auto-multiple-choice/default.nix
+++ b/pkgs/applications/misc/auto-multiple-choice/default.nix
@@ -90,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: rec {
       XMLWriter
     ]}:"$out/share/perl5 \
     --prefix XDG_DATA_DIRS : "$out/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
+    --prefix PATH : "$out/bin" \
     --set TEXINPUTS ":.:$out/tex/latex"
   '';
 
