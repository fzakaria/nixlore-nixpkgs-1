From: "Julia DeMille" <me@jdemille.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/31] tmuxPlugins.urlview: remove
Date: Fri, 08 Dec 2023 17:20:30 +0000
Message-ID: <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
In-Reply-To: <272954@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954/commits/a69f39e6fb71db693ab8be8cae8f245dcf3f967b
X-GitHub-Login: judemille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

urlview was removed from nixpkgs by facb7a38b3a0a7f276f8a7f7902cb126b51e87f4.
the tmux plugin cannot exist without it.

Signed-off-by: Julia DeMille <me@jdemille.com>
---
 pkgs/misc/tmux-plugins/default.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index e374bf2ad173..1f975f92cbd3 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -646,20 +646,6 @@ in rec {
     inherit mkTmuxPlugin;
   };
 
-  urlview = mkTmuxPlugin {
-    pluginName = "urlview";
-    version = "unstable-2016-01-06";
-    src = fetchFromGitHub {
-      owner = "tmux-plugins";
-      repo = "tmux-urlview";
-      rev = "b84c876cffdd22990b4ab51247e795cbd7813d53";
-      sha256 = "1jp4jq57cn116b3i34v6yy69izd8s6mp2ijr260cw86g0470k0fn";
-    };
-    postInstall = ''
-      sed -i -e '14,20{s|urlview|${pkgs.urlview}/bin/urlview|g}' $target/urlview.tmux
-    '';
-  };
-
   vim-tmux-focus-events = mkTmuxPlugin {
     pluginName = "vim-tmux-focus-events";
     version = "1.0.0-unstable-2021-04-27";
