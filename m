From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] poke: disable hanging darwin Hydra builds
Date: Fri, 15 Nov 2024 16:25:25 +0000
Message-ID: <356213.patch.54855316eba0@nixpkgs.nixlore.dev>
In-Reply-To: <356213@nixpkgs.nixlore.dev>
References: <356213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356213/commits/54855316eba0075c70bf314e378bcdee9c4ae516
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/trunk/poke.x86_64-darwin
(cherry picked from commit e0ea204b3185a661636e7a2179622f14d9001411)
---
 pkgs/by-name/po/poke/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/poke/package.nix b/pkgs/by-name/po/poke/package.nix
index 0f392f3cbe8d..5b078d263e48 100644
--- a/pkgs/by-name/po/poke/package.nix
+++ b/pkgs/by-name/po/poke/package.nix
@@ -86,6 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ AndersonTorres kira-bruneau ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
+    hydraPlatforms = lib.platforms.linux; # build hangs on Darwin platforms, needs investigation
   };
 })
