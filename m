From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] racket: mark Darwin as badPlatforms
Date: Sat, 14 Dec 2024 14:18:22 +0000
Message-ID: <365194.patch.1e81dc5584bc@nixpkgs.nixlore.dev>
In-Reply-To: <365194@nixpkgs.nixlore.dev>
References: <365194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365194/commits/1e81dc5584bc9c02c13a5ff56ba9bafd58a5da09
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/racket/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index 1a096dd8b589..b5c40f363e3f 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -252,5 +252,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ rc-zb ];
     mainProgram = "racket";
     platforms = lib.platforms.${if isMinimal then "all" else "unix"};
+    badPlatforms = lib.platforms.darwin;
   };
 })
