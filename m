From: "williamhsieh" <williamhsieh@synology.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix: remove source code and tests
Date: Thu, 11 Jan 2024 04:03:07 +0000
Message-ID: <280173.patch.893c54dfbf49@nixpkgs.nixlore.dev>
In-Reply-To: <280173@nixpkgs.nixlore.dev>
References: <280173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280173/commits/893c54dfbf49c7318af10fff7f3b22bd6160bdf5
X-GitHub-Login: WilliamHsieh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 2d7acfeda5ac..d13dacf4e078 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -255,6 +255,7 @@ in rec {
     nativeBuildInputs = [ pkgs.makeWrapper pkgs.crystal pkgs.shards ];
     postInstall = ''
       shards build --production
+      rm -rf $target/*
       cp -r bin $target/bin
       echo "$target/bin/${pluginName} load-config" > $target/${rtpFilePath}
       chmod +x $target/${rtpFilePath}
