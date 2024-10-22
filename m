From: "caryoscelus" <caryoscelus@gmx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] cataclysm-bn-git: fix meta
Date: Tue, 22 Oct 2024 11:14:26 +0000
Message-ID: <350460.patch.67924d8edbbb@nixpkgs.nixlore.dev>
In-Reply-To: <350460@nixpkgs.nixlore.dev>
References: <350460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350460/commits/67924d8edbbba7e43b12582d43b794d633766246
X-GitHub-Login: caryoscelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/bn-git.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/bn-git.nix b/pkgs/games/cataclysm-dda/bn-git.nix
index 9f9d1171771c..b86c9ba773c2 100644
--- a/pkgs/games/cataclysm-dda/bn-git.nix
+++ b/pkgs/games/cataclysm-dda/bn-git.nix
@@ -35,8 +35,27 @@ let
     ];
 
     meta = common.meta // {
-      maintainers = with lib.maintainers;
-      common.meta.maintainers ++ [ rardiol ];
+      description = "Roguelike with sci-fi elements set in a post-apocalyptic world";
+      longDescription = ''
+        Cataclysm: Bright Nights is a roguelike with sci-fi elements set in a
+        post-apocalyptic world, a fork of Cataclysm: Dark Days Ahead.
+
+        While some have described it as a "zombie game", there is far more to
+        Cataclysm than that. Struggle to survive in a harsh, persistent,
+        procedurally generated world. Scavenge the remnants of a dead
+        civilization for food, equipment, or, if you are lucky, a vehicle with a
+        full tank of gas to get you the hell out of there.
+
+        Fight to defeat or escape from a wide variety of powerful monstrosities,
+        from zombies to giant insects to killer robots and things far stranger
+        and deadlier, and against the others like yourself, who want what you
+        have.
+
+        Find a way to stop the Cataclysm ... or become one of its strongest
+        monsters.
+      '';
+      homepage = "https://cataclysmbn.org/";
+      maintainers = with lib.maintainers; common.meta.maintainers ++ [ caryoscelus ];
     };
   });
 in
