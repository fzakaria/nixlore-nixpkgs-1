From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/39] telegram-desktop: 5.3.0 -> 5.3.1
Date: Wed, 18 Sep 2024 12:11:20 +0000
Message-ID: <342783.patch.a0e932665775@nixpkgs.nixlore.dev>
In-Reply-To: <342783@nixpkgs.nixlore.dev>
References: <342783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342783/commits/a0e9326657759c8ba2dbf4dcd765f5ae16cfdf04
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/telegramdesktop/tdesktop/compare/v5.3.0...v5.3.1

Changelog: https://github.com/telegramdesktop/tdesktop/releases/tag/v5.3.1
(cherry picked from commit e6a2e5b212ab95f9bb8f790a69fa172238c7c782)
---
 .../telegram/telegram-desktop/default.nix                   | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 02f17029b6db..d481f90f09ab 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -38,6 +38,7 @@
 , xdg-utils
 , microsoft-gsl
 , rlottie
+, ada
 , stdenv
 , darwin
 , lld
@@ -62,14 +63,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop";
-  version = "5.3.0";
+  version = "5.3.1";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
     repo = "tdesktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-RmbMY73tCBZG69tSCZxNiKvqM9pFQObqppcMvyKXqxY=";
+    hash = "sha256-r5cAEoU6PLA5bQgGpyxzU2qKwQ6DC911FYaVbl+9mZA=";
   };
 
   patches = [
@@ -130,6 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
     tg_owt
     microsoft-gsl
     rlottie
+    ada
   ] ++ lib.optionals stdenv.isLinux [
     qtwayland
     gtk3
