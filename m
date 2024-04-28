From: "duvetfall" <git@myxa.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] telegram-desktop: refactor
Date: Sun, 28 Apr 2024 23:36:49 +0000
Message-ID: <307584.patch.0e596b62e51b@nixpkgs.nixlore.dev>
In-Reply-To: <307584@nixpkgs.nixlore.dev>
References: <307584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307584/commits/0e596b62e51b22983e69d52bd14e96553735d4f2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make mainProgram to an argument instead of variable.
This adds flexibility for packaging Telegram Desktop forks.
---
 .../instant-messengers/telegram/telegram-desktop/default.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 0d46fea51351..7ebd5a76522c 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -43,6 +43,7 @@
 , lld
 , libicns
 , nix-update-script
+, mainProgram ? if stdenv.isLinux then "telegram-desktop" else "Telegram"
 }:
 
 # Main reference:
@@ -59,7 +60,6 @@ let
       cxxStandard = "20";
     };
   };
-  mainProgram = if stdenv.isLinux then "telegram-desktop" else "Telegram";
 in
 stdenv.mkDerivation rec {
   pname = "telegram-desktop";
