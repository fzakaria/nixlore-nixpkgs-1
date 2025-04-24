From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-container-registry: nixfmt
Date: Thu, 24 Apr 2025 10:59:00 +0000
Message-ID: <401403.patch.da540a729cb4@nixpkgs.nixlore.dev>
In-Reply-To: <401403@nixpkgs.nixlore.dev>
References: <401403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401403/commits/da540a729cb4523b9ab684d3993c992eed89661b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A hot fix to a PR #401350 which did not wait for nixfmt CI check.
---
 pkgs/by-name/gi/gitlab-container-registry/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
index d8955a2c8453..2c34e952b6d6 100644
--- a/pkgs/by-name/gi/gitlab-container-registry/package.nix
+++ b/pkgs/by-name/gi/gitlab-container-registry/package.nix
@@ -35,7 +35,10 @@ buildGoModule rec {
   meta = with lib; {
     description = "GitLab Docker toolset to pack, ship, store, and deliver content";
     license = licenses.asl20;
-    teams = with teams; [ gitlab cyberus ];
+    teams = with teams; [
+      gitlab
+      cyberus
+    ];
     platforms = platforms.unix;
   };
 }
