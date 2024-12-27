From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlcs,mir_2_15: Fix GCC 14 compat
Date: Fri, 27 Dec 2024 01:34:26 +0000
Message-ID: <368425.rc1898177237@nixpkgs.nixlore.dev>
In-Reply-To: <368425.patch.cc38f61d50a2@nixpkgs.nixlore.dev>
References: <368425@nixpkgs.nixlore.dev> <368425.patch.cc38f61d50a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368425#discussion_r1898177237
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlcs/package.nix b/pkgs/by-name/wl/wlcs/package.nix
> @@ -38,6 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
>      wayland-scanner # needed by cmake
>    ];
>  
> +  # Whatever default optimisation level is in use here (can reproduce with -O3) breaks std::function usage in some tests
> +  env.NIX_CFLAGS_COMPILE = "-O2";

seems like `-Werror` is enabled.
```suggestion
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=maybe-uninitialized";
```
I was able to get it to compile with out disabling the warning but it is weird.
5x.diff
```diff
diff --git a/tests/xdg_popup.cpp b/tests/xdg_popup.cpp
index 99c2a0b..41ee16d 100644
--- a/tests/xdg_popup.cpp
+++ b/tests/xdg_popup.cpp
@@ -734,6 +734,10 @@ INSTANTIATE_TEST_SUITE_P(
     Default,
     XdgPopupPositionerTest,
     testing::Values(
+        PositionerTestParams{"default values", (window_width - popup_width) / 2, (window_height - popup_height) / 2, PositionerParams()},
+        PositionerTestParams{"default values", (window_width - popup_width) / 2, (window_height - popup_height) / 2, PositionerParams()},
+        PositionerTestParams{"default values", (window_width - popup_width) / 2, (window_height - popup_height) / 2, PositionerParams()},
+        PositionerTestParams{"default values", (window_width - popup_width) / 2, (window_height - popup_height) / 2, PositionerParams()},
         PositionerTestParams{"default values", (window_width - popup_width) / 2, (window_height - popup_height) / 2, PositionerParams()}
     ));
 

```
