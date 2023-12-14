From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL2_image: 2.6.3 -> 2.8.2
Date: Thu, 14 Dec 2023 22:10:07 +0000
Message-ID: <274185.c1856764786@nixpkgs.nixlore.dev>
In-Reply-To: <274185@nixpkgs.nixlore.dev>
References: <274185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274185#issuecomment-1856764786
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change that caused `hedgewars` regression is https://github.com/libsdl-org/SDL_image/commit/bf0821bcc71f16ba3c4282ec2e6aad29684faf57 . It exposes palette-based `PNG` files as palette-based surfaces (as opposed to directly encoded `RGB`-based surfaces). Seemingly working hack which is an equivalent of the revert:

```diff
--- a/src/IMG_stb.c
+++ b/src/IMG_stb.c
@@ -106,7 +106,7 @@ SDL_Surface *IMG_LoadSTB_RW(SDL_RWops *src)
             magic[14] == 'D' &&
             magic[15] == 'R' &&
             magic[25] == PNG_COLOR_INDEXED) {
-            use_palette = SDL_TRUE;
+            //use_palette = SDL_TRUE;
         }
     }
     SDL_RWseek(src, start, RW_SEEK_SET);
```

Other games like `vcmi`, `fheroes2`, `chromium-bsu`, `wesnoth`, `blobwars` work without the problems. Either because they don't peek at image internals or because they don't have such PNGs.
