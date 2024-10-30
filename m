From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] telegram-desktop: stop overriding abseil-cpp
Date: Wed, 30 Oct 2024 11:51:27 +0000
Message-ID: <352359.patch.1ba6efe78729@nixpkgs.nixlore.dev>
In-Reply-To: <352359@nixpkgs.nixlore.dev>
References: <352359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352359/commits/1ba6efe7872964fa970512f4bb887cc9d0ee21e1
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works just fine without that nowadays
---
 .../instant-messengers/telegram/telegram-desktop/default.nix  | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 6f6246702894..bbfb477acf5d 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -55,10 +55,8 @@
 
 let
   tg_owt = callPackage ./tg_owt.nix {
+    # tg_owt should use the same compiler
     inherit stdenv;
-    abseil-cpp = abseil-cpp.override {
-      cxxStandard = "20";
-    };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
