From: "Juergen Fitschen" <me@jue.yt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncurses: fix unicode support
Date: Tue, 18 Mar 2025 08:27:33 +0000
Message-ID: <390887.patch.7c6575cbe415@nixpkgs.nixlore.dev>
In-Reply-To: <390887@nixpkgs.nixlore.dev>
References: <390887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390887/commits/7c6575cbe41563aed941970c2affc7e8c44d3d31
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has become opt-out instead of opt-in in ncurses version 6.5.
---
 pkgs/development/libraries/ncurses/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index 16ee5939891d..fdaed1c50758 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-versioned-syms"
   ]
   ++ lib.optional (!finalAttrs.separateDebugInfo) "--without-debug"
-  ++ lib.optional unicodeSupport "--enable-widec"
+  ++ lib.optional (!unicodeSupport) "--disable-widec"
   ++ lib.optional (!withCxx) "--without-cxx"
   ++ lib.optional (abiVersion == "5") "--with-abi-version=5"
   ++ lib.optional stdenv.hostPlatform.isNetBSD "--enable-rpath"
