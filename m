From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sov: mark as broken on Darwin
Date: Wed, 18 Sep 2024 16:51:35 +0000
Message-ID: <342841.patch.d91203cd4ceb@nixpkgs.nixlore.dev>
In-Reply-To: <342841@nixpkgs.nixlore.dev>
References: <342841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342841/commits/d91203cd4ceb6e9f7ffbcda8ad09063e287c1231
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sov/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/so/sov/package.nix b/pkgs/by-name/so/sov/package.nix
index 79de58d4f33c..e01b1c8f9446 100644
--- a/pkgs/by-name/so/sov/package.nix
+++ b/pkgs/by-name/so/sov/package.nix
@@ -63,5 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "sov";
     maintainers = with lib.maintainers; [ AndersonTorres ];
     inherit (wayland.meta) platforms;
+    # sys/timerfd.h header inexistent
+    broken = stdenv.isDarwin;
   };
 })
