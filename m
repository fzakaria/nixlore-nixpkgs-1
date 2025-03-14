From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotatogram-desktop.tg_owt: fix build
Date: Fri, 14 Mar 2025 09:02:56 +0000
Message-ID: <389762.patch.ba638a2261a0@nixpkgs.nixlore.dev>
In-Reply-To: <389762@nixpkgs.nixlore.dev>
References: <389762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389762/commits/ba638a2261a03efcdcae9583c315c291adc7dd9a
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/telegram/kotatogram-desktop/default.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index 36b350daf944..06b283a60766 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -22,7 +22,7 @@ let
       fetchSubmodules = true;
     };
 
-    patches = (oldAttrs.patches or [ ]) ++ [
+    patches = [
       (fetchpatch {
         url = "https://webrtc.googlesource.com/src/+/e7d10047096880feb5e9846375f2da54aef91202%5E%21/?format=TEXT";
         decode = "base64 -d";
