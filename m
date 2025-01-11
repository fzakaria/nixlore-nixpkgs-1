From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] .....
Date: Sat, 11 Jan 2025 17:30:22 +0000
Message-ID: <372991.patch.b1de6446d40b@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/b1de6446d40b18e1f183af1baba71fd74b8f454d
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index af1f27586676..9e912df46a78 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -63,9 +63,10 @@ desktopItem = makeDesktopItem rec {
   desktopName = "War Thunder";
   categories = [ "Game" ];
 };
-  acesx86_64 = writeShellApplication rec {
+  acesx86_64 = writeShellScript rec {
   name = "acesx86_64";
-  nativeBuildInputs = [ ${pkgs.bash} ];
+  nativeBuildInputs = [ pkgs.bash ];
+  destination = "$out/acesx86_64";
   text = ''
     #!/bin/bash
     export ACES64_DIR=$HOME/.aces64
