From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitlab-container-registry: Update maintainers
Date: Thu, 24 Apr 2025 08:07:58 +0000
Message-ID: <401350.patch.b26bce16bca6@nixpkgs.nixlore.dev>
In-Reply-To: <401350@nixpkgs.nixlore.dev>
References: <401350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401350/commits/b26bce16bca663043400f20a7efc4aaf5fd25284
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of listing GitLab maintainers individually, we could just use
`teams.gitlab` directly.
---
 pkgs/by-name/gi/gitlab-container-registry/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
index 2b24285f6cd2..9ee4edf464ad 100644
--- a/pkgs/by-name/gi/gitlab-container-registry/package.nix
+++ b/pkgs/by-name/gi/gitlab-container-registry/package.nix
@@ -35,13 +35,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "GitLab Docker toolset to pack, ship, store, and deliver content";
     license = licenses.asl20;
-    maintainers =
-      with maintainers;
-      [
-        leona
-        yayayayaka
-      ]
-      ++ teams.cyberus.members;
+    teams = with teams; [ gitlab cyberius ];
     platforms = platforms.unix;
   };
 }
