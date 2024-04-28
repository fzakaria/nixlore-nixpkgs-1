From: "duvetfall" <git@myxa.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] telegram-desktop: refactor
Date: Sun, 28 Apr 2024 23:36:50 +0000
Message-ID: <307584.patch.573ce1266b94@nixpkgs.nixlore.dev>
In-Reply-To: <307584@nixpkgs.nixlore.dev>
References: <307584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307584/commits/573ce1266b94405eae63f1a826a23873621cffca
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set API ID and hash in arguments.
---
 .../telegram/telegram-desktop/default.nix                 | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 7ebd5a76522c..69997dd12e59 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -44,6 +44,9 @@
 , libicns
 , nix-update-script
 , mainProgram ? if stdenv.isLinux then "telegram-desktop" else "Telegram"
+# We're allowed to used the API ID of the Snap package:
+, apiId ? 611335
+, apiHash ? "d524b414d21f4d37f08684c1df41ac9c"
 }:
 
 # Main reference:
@@ -186,9 +189,8 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-Ddisable_autoupdate=ON"
-    # We're allowed to used the API ID of the Snap package:
-    "-DTDESKTOP_API_ID=611335"
-    "-DTDESKTOP_API_HASH=d524b414d21f4d37f08684c1df41ac9c"
+    "-DTDESKTOP_API_ID=${toString apiId}"
+    "-DTDESKTOP_API_HASH=${apiHash}"
     # See: https://github.com/NixOS/nixpkgs/pull/130827#issuecomment-885212649
     "-DDESKTOP_APP_USE_PACKAGED_FONTS=OFF"
     "-DDESKTOP_APP_DISABLE_SCUDO=ON"
