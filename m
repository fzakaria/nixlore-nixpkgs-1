From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] manaplus: use badPlatforms instead of broken
Date: Mon, 06 Jan 2025 18:25:41 +0000
Message-ID: <371516.patch.8354760b479e@nixpkgs.nixlore.dev>
In-Reply-To: <371516@nixpkgs.nixlore.dev>
References: <371516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371516/commits/8354760b479ec9d27a660c11084cbc7d0ea7115a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e888c89b283c7067ff15bc425a7979358f92afef)
---
 pkgs/by-name/ma/manaplus/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/manaplus/package.nix b/pkgs/by-name/ma/manaplus/package.nix
index e78f6fc08a02..f6390f2f0f92 100644
--- a/pkgs/by-name/ma/manaplus/package.nix
+++ b/pkgs/by-name/ma/manaplus/package.nix
@@ -73,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Free OpenSource 2D MMORPG client";
     homepage = "https://manaplus.org/";
     license = lib.licenses.gpl2Plus;
-    broken = stdenv.hostPlatform.isDarwin;
+    platforms = lib.platforms.all;
+    badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];
   };
 })
