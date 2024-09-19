From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Thu, 19 Sep 2024 18:55:08 +0000
Message-ID: <341219.c2361938876@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2361938876
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `steam-run-free` can be fixed by checking if `steam` is `null` before adding it to `targetPkgs`:
```diff
diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index a8fef6d11ca2..00b6d971c82e 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -20,8 +20,6 @@ let
 
     # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#command-line-tools
     targetPkgs = pkgs: with pkgs; [
-      steam
-
       bash
       coreutils
       file
@@ -42,7 +40,9 @@ let
         mkdir -p $out
         ln -s ${xorg.libX11}/share $out/share
       '')
-    ] ++ extraPkgs pkgs;
+    ]
+    ++ lib.optional (steam != null) pkgs.steamPackages.steam
+    ++ extraPkgs pkgs;
 
     # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#shared-libraries
     multiPkgs = pkgs: with pkgs; [
```

It's still weird that it's causing Lix & Nix to crash though :confused: - especially since it wasn't crashing before this PR.
