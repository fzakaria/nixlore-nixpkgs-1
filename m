From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/misc/tmux-plugins/default.nix
Date: Thu, 11 Jan 2024 04:03:08 +0000
Message-ID: <280173.patch.53c448e421d1@nixpkgs.nixlore.dev>
In-Reply-To: <280173@nixpkgs.nixlore.dev>
References: <280173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280173/commits/53c448e421d157c56d07d8bde20afa1ea38cced0
X-GitHub-Login: WilliamHsieh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index d13dacf4e078..8fa8f654d76b 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -255,7 +255,7 @@ in rec {
     nativeBuildInputs = [ pkgs.makeWrapper pkgs.crystal pkgs.shards ];
     postInstall = ''
       shards build --production
-      rm -rf $target/*
+      rm -rf $target/* $target/.*
       cp -r bin $target/bin
       echo "$target/bin/${pluginName} load-config" > $target/${rtpFilePath}
       chmod +x $target/${rtpFilePath}
