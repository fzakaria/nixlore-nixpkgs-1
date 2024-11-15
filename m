From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lbreakout2: disable hanging darwin Hydra builds
Date: Fri, 15 Nov 2024 16:25:28 +0000
Message-ID: <356213.patch.c7400e3e4779@nixpkgs.nixlore.dev>
In-Reply-To: <356213@nixpkgs.nixlore.dev>
References: <356213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356213/commits/c7400e3e477925025ca590162c0d1199afa24d61
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/staging-next/lbreakout2.aarch64-darwin
(cherry picked from commit 7a25334a149d962bee96cce65d725e6d4cd1382c)
---
 pkgs/by-name/lb/lbreakout2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lb/lbreakout2/package.nix b/pkgs/by-name/lb/lbreakout2/package.nix
index 980cfee4e118..4853162ab111 100644
--- a/pkgs/by-name/lb/lbreakout2/package.nix
+++ b/pkgs/by-name/lb/lbreakout2/package.nix
@@ -49,5 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "lbreakout2";
     maintainers = with lib.maintainers; [ AndersonTorres ciil ];
     platforms = lib.platforms.unix;
+    hydraPlatforms = lib.platforms.linux; # build hangs on both Darwin platforms, needs investigation
   };
 })
