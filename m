From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] teamspeak3: remove NIX_REDIRECTS
Date: Thu, 07 Nov 2024 07:24:09 +0000
Message-ID: <354161.patch.585c5ae3bcfa@nixpkgs.nixlore.dev>
In-Reply-To: <354161@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161/commits/585c5ae3bcfa10c71f5d0609eca4448eaf2b92d0
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lib was removed earlier, so this doen't have any effect. It didn't appear to
cause any issues.
---
 pkgs/by-name/te/teamspeak3/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/te/teamspeak3/package.nix b/pkgs/by-name/te/teamspeak3/package.nix
index 42bf8a65029d..b7ccde2d1390 100644
--- a/pkgs/by-name/te/teamspeak3/package.nix
+++ b/pkgs/by-name/te/teamspeak3/package.nix
@@ -7,7 +7,6 @@
   glib,
   qt5,
   libsForQt5,
-  xkeyboard_config,
   perl,
   libcxx,
   autoPatchelfHook,
@@ -108,7 +107,6 @@ stdenv.mkDerivation rec {
   qtWrapperArgs = [
     # wayland is currently broken, remove when TS3 fixes that
     "--set QT_QPA_PLATFORM xcb"
-    "--set NIX_REDIRECTS /usr/share/X11/xkb=${xkeyboard_config}/share/X11/xkb"
   ];
 
   installPhase = ''
