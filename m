From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] readline: Cleanup for staging
Date: Wed, 10 Jan 2024 21:11:07 +0000
Message-ID: <280119.patch.a997ee19c289@nixpkgs.nixlore.dev>
In-Reply-To: <280119@nixpkgs.nixlore.dev>
References: <280119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280119/commits/a997ee19c2894c0cb90eede9fb94756d32163411
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We clean up #280099 by making the the mingw patches unconditional, using
the slight modifications to one patch in
https://github.com/msys2/MINGW-packages/pull/19701 to do so.

This is a separate commit so so #280099 can go to master right away.
---
 pkgs/development/libraries/readline/8.2.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/readline/8.2.nix b/pkgs/development/libraries/readline/8.2.nix
index 72e3370576e7..f6a9c9ef995a 100644
--- a/pkgs/development/libraries/readline/8.2.nix
+++ b/pkgs/development/libraries/readline/8.2.nix
@@ -33,39 +33,38 @@ stdenv.mkDerivation rec {
      in
        import ./readline-8.2-patches.nix patch);
 
-  patches = lib.optionals (curses-library.pname == "ncurses") [
-    ./link-against-ncurses.patch
-  ] ++ [
+  patches = upstreamPatches ++ [
     ./no-arch_only-8.2.patch
-  ]
-  ++ upstreamPatches
-  ++ lib.optionals stdenv.hostPlatform.isWindows [
     (fetchpatch {
       name = "0001-sigwinch.patch";
-      url = "https://github.com/msys2/MINGW-packages/raw/90e7536e3b9c3af55c336d929cfcc32468b2f135/mingw-w64-readline/0001-sigwinch.patch";
+      url = "https://github.com/msys2/MINGW-packages/raw/b81ea935fc1d885134d4ff5463f639f10e34a29e/mingw-w64-readline/0001-sigwinch.patch";
       stripLen = 1;
       hash = "sha256-sFK6EJrSNl0KLWqFv5zBXaQRuiQoYIZVoZfa8BZqfKA=";
     })
     (fetchpatch {
       name = "0002-event-hook.patch";
-      url = "https://github.com/msys2/MINGW-packages/raw/3476319d2751a676b911f3de9e1ec675081c03b8/mingw-w64-readline/0002-event-hook.patch";
+      url = "https://github.com/msys2/MINGW-packages/raw/b81ea935fc1d885134d4ff5463f639f10e34a29e/mingw-w64-readline/0002-event-hook.patch";
       stripLen = 1;
-      hash = "sha256-F8ytYuIjBtH83ZCJdf622qjwSw+wZEVyu53E/mPsoAo=";
+      hash = "sha256-zJo/7Id0mizyBCYFeGGoZj3r+qPOcdYZvjVz5nc+02k=";
     })
     (fetchpatch {
       name = "0003-fd_set.patch";
-      url = "https://github.com/msys2/MINGW-packages/raw/35830ab27e5ed35c2a8d486961ab607109f5af50/mingw-w64-readline/0003-fd_set.patch";
+      url = "https://github.com/msys2/MINGW-packages/raw/b81ea935fc1d885134d4ff5463f639f10e34a29e/mingw-w64-readline/0003-fd_set.patch";
       stripLen = 1;
       hash = "sha256-UiaXZRPjKecpSaflBMCphI2kqOlcz1JkymlCrtpMng4=";
     })
     (fetchpatch {
       name = "0004-locale.patch";
-      url = "https://github.com/msys2/MINGW-packages/raw/f768c4b74708bb397a77e3374cc1e9e6ef647f20/mingw-w64-readline/0004-locale.patch";
+      url = "https://github.com/msys2/MINGW-packages/raw/b81ea935fc1d885134d4ff5463f639f10e34a29e/mingw-w64-readline/0004-locale.patch";
       stripLen = 1;
       hash = "sha256-dk4343KP4EWXdRRCs8GRQlBgJFgu1rd79RfjwFD/nJc=";
     })
+  ] ++ lib.optionals (curses-library.pname == "ncurses") [
+    ./link-against-ncurses.patch
   ];
 
+  enableParallelBuilding = true;
+
   meta = with lib; {
     description = "Library for interactive line editing";
 
