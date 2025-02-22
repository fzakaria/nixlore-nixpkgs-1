From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] pkgs/stdenv/darwin: drop openbsm from the bootstrap
Date: Sat, 22 Feb 2025 14:09:25 +0000
Message-ID: <384254.patch.18c8cb56112a@nixpkgs.nixlore.dev>
In-Reply-To: <384254@nixpkgs.nixlore.dev>
References: <384254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384254/commits/18c8cb56112a13f76e3cb6b434ef8f9a1b8dea51
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s not actually used by anything in the bootstrap, so avoid building
it unnecessarily.
---
 pkgs/stdenv/darwin/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 2a66a0c572b7..cfb99f593706 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -321,7 +321,6 @@ let
       libxml2
       libxo
       ncurses
-      openbsm
       openpam
       xcbuild
       zlib
@@ -1133,7 +1132,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               ncurses.dev
               ncurses.man
               ncurses.out
-              openbsm
               openpam
               openssl.out
               patch
