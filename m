From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL2_gfx: fix underlinking against `-lm`
Date: Sun, 20 Apr 2025 18:57:35 +0000
Message-ID: <400295.c2817294590@nixpkgs.nixlore.dev>
In-Reply-To: <400295@nixpkgs.nixlore.dev>
References: <400295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400295#issuecomment-2817294590
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`freeciv_sdl2` fails to build because it unnecessarily includes `SDL_syswm.h` which depends on X11. I've sent a patch upstream: <https://redmine.freeciv.org/issues/1314>

It builds on my machine with this patch
```diff
diff --git a/pkgs/games/freeciv/default.nix b/pkgs/games/freeciv/default.nix
index c0f7767bd5c1..be8a8fb0e73c 100644
--- a/pkgs/games/freeciv/default.nix
+++ b/pkgs/games/freeciv/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   autoreconfHook,
   lua5_3,
   pkg-config,
@@ -43,6 +44,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-lT3sXD5lFjG/63eBXEG+rU9idem/8kXfUXj6iB3AGOg=";
   };
 
+  patches = [
+    (fetchpatch {
+      # https://redmine.freeciv.org/issues/1314
+      url = "https://redmine.freeciv.org/attachments/download/1716/0001-Remove-unused-SDL_syswm-header.patch";
+      hash = "sha256-gmVq9s747CB1hl3khpn40G0B4M1FsDgg1ByxfRsQk1Q=";
+    })
+  ];
+
   postPatch = ''
     for f in {common,utility}/*.py; do
       substituteInPlace $f \
```
