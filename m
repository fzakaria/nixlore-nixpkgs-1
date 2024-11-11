From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] vp: disable hanging darwin Hydra builds
Date: Mon, 11 Nov 2024 08:38:11 +0000
Message-ID: <355159.patch.fe6432fe76a3@nixpkgs.nixlore.dev>
In-Reply-To: <355159@nixpkgs.nixlore.dev>
References: <355159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355159/commits/fe6432fe76a323352b89d4bbd4dbaba8e55a9f20
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/trunk/vp.aarch64-darwin
---
 pkgs/by-name/vp/vp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vp/vp/package.nix b/pkgs/by-name/vp/vp/package.nix
index 0676ef14f2aa..0420ed79f9a1 100644
--- a/pkgs/by-name/vp/vp/package.nix
+++ b/pkgs/by-name/vp/vp/package.nix
@@ -44,5 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "vp";
     maintainers = with lib.maintainers; [ AndersonTorres ];
     inherit (SDL.meta) platforms;
+    hydraPlatforms = lib.platforms.linux; # build hangs on both Darwin platforms, needs investigation
   };
 })
