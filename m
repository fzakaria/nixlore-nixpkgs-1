From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] vlc: fix with strictDeps = true
Date: Tue, 03 Dec 2024 12:15:00 +0000
Message-ID: <361434.patch.80b53fa2ce43@nixpkgs.nixlore.dev>
In-Reply-To: <361434@nixpkgs.nixlore.dev>
References: <361434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361434/commits/80b53fa2ce431b16890ebd385b4786a05e747bd9
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vl/vlc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 2c005cbfa434..f93efd316cb5 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -189,6 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
     systemd
     taglib
     xcbutilkeysyms
+    wayland-scanner # only required for configure script
     zlib
   ]
   ++ optionals (!stdenv.hostPlatform.isAarch && !onlyLibVLC) [ live555 ]
@@ -207,6 +208,7 @@ stdenv.mkDerivation (finalAttrs: {
     qtx11extras
   ])
   ++ optionals (waylandSupport && withQt5) [ libsForQt5.qtwayland ];
+  strictDeps = true;
 
   env = {
     # vlc depends on a c11-gcc wrapper script which we don't have so we need to
