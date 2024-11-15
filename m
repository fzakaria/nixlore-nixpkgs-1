From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] vp: disable hanging darwin Hydra builds
Date: Fri, 15 Nov 2024 16:25:24 +0000
Message-ID: <356213.patch.d862fb41db4e@nixpkgs.nixlore.dev>
In-Reply-To: <356213@nixpkgs.nixlore.dev>
References: <356213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356213/commits/d862fb41db4e27f4861f966dbf61888494879a30
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/trunk/vp.aarch64-darwin
(cherry picked from commit fe6432fe76a323352b89d4bbd4dbaba8e55a9f20)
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
