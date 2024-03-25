From: "Mahmoud Ayman" <mahmoudk1000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki-bin: clear plugin path environment variable
Date: Mon, 25 Mar 2024 18:31:44 +0000
Message-ID: <298981.patch.23251e3e0c2c@nixpkgs.nixlore.dev>
In-Reply-To: <298981@nixpkgs.nixlore.dev>
References: <298981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298981/commits/23251e3e0c2cf208270d3f7a52ac7500ee23c42c
X-GitHub-Login: mahmoudk1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: SuperSandro2000 <sandro.jaeckel@gmail.com>
---
 pkgs/games/anki/bin.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
index cb872c7a54dd..d6789f63b82d 100644
--- a/pkgs/games/anki/bin.nix
+++ b/pkgs/games/anki/bin.nix
@@ -54,6 +54,11 @@ let
     inherit pname version;
     name = null; # Appimage sets it to "appimage-env"
 
+    profile = ''
+      # anki vendors QT and mixing QT versions usually causes crashes
+      unset QT_PLUGIN_PATH
+    '';
+
     # Dependencies of anki
     targetPkgs = pkgs: (with pkgs; [ xorg.libxkbfile xcb-util-cursor-HEAD krb5 ]);
 
