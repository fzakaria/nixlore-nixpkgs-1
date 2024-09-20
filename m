From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kabeljau: Disable on Darwin
Date: Fri, 20 Sep 2024 20:40:32 +0000
Message-ID: <343347.patch.b08c2b083847@nixpkgs.nixlore.dev>
In-Reply-To: <343347@nixpkgs.nixlore.dev>
References: <343347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343347/commits/b08c2b083847336f1f19cfae1a684e3969344ed6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/kabeljau/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/kabeljau/default.nix b/pkgs/games/kabeljau/default.nix
index 7f917dce4b3d..525dcce5c7ae 100644
--- a/pkgs/games/kabeljau/default.nix
+++ b/pkgs/games/kabeljau/default.nix
@@ -37,5 +37,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://codeberg.org/annaaurora/kabeljau";
     license = licenses.lgpl3Only;
     maintainers = with maintainers; [ annaaurora ];
+    broken = stdenvNoCC.isDarwin; # #343346 installation failure when Inkscape tries to escape the sandbox
   };
 }
