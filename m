From: "novenary" <novenary@kwak.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "tdesktop: fix for loading libXcursor"
Date: Tue, 07 Nov 2023 01:15:15 +0000
Message-ID: <265976.patch.b512c6aa2861@nixpkgs.nixlore.dev>
In-Reply-To: <265976@nixpkgs.nixlore.dev>
References: <265976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265976/commits/b512c6aa28610f3d4c7c2647a0960184c606e9fc
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hack breaks programs executed by telegram, and appears not to be
necessary any longer.

Tracing shows neither tdesktop nor its dependencies actually link
against libXcursor, load it via dlopen, or call into it.

This reverts commit 910b2be5ac08264311123d3add6d81e8e6fd05b8.

Updates: #181176
---
 .../instant-messengers/telegram/telegram-desktop/default.nix    | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 3687379f8b4f..b8de2d5ed590 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -53,7 +53,6 @@
 , libthai
 , libdatrie
 , xdg-utils
-, xorg
 , libsysprof-capture
 , libpsl
 , brotli
@@ -217,7 +216,6 @@ stdenv.mkDerivation rec {
     wrapProgram $out/bin/telegram-desktop \
       "''${gappsWrapperArgs[@]}" \
       "''${qtWrapperArgs[@]}" \
-      --prefix LD_LIBRARY_PATH : "${xorg.libXcursor}/lib" \
       --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
   '';
 
