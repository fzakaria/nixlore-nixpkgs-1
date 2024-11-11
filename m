From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lbreakout2: disable hanging darwin Hydra builds
Date: Mon, 11 Nov 2024 08:38:15 +0000
Message-ID: <355159.patch.7a25334a149d@nixpkgs.nixlore.dev>
In-Reply-To: <355159@nixpkgs.nixlore.dev>
References: <355159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355159/commits/7a25334a149d962bee96cce65d725e6d4cd1382c
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/staging-next/lbreakout2.aarch64-darwin
---
 pkgs/by-name/lb/lbreakout2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lb/lbreakout2/package.nix b/pkgs/by-name/lb/lbreakout2/package.nix
index bd88ac2a21f2..d845a6e009c1 100644
--- a/pkgs/by-name/lb/lbreakout2/package.nix
+++ b/pkgs/by-name/lb/lbreakout2/package.nix
@@ -45,5 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "lbreakout2";
     maintainers = with lib.maintainers; [ AndersonTorres ciil ];
     platforms = lib.platforms.unix;
+    hydraPlatforms = lib.platforms.linux; # build hangs on both Darwin platforms, needs investigation
   };
 })
