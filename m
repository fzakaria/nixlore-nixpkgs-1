From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stdenv/darwin: remove libunistring
Date: Thu, 12 Dec 2024 07:11:15 +0000
Message-ID: <364495.patch.5ab79f9898eb@nixpkgs.nixlore.dev>
In-Reply-To: <364495@nixpkgs.nixlore.dev>
References: <364495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364495/commits/5ab79f9898eb375b00f7624074dc87d92a091f17
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libunistring doesn't appear to be used in the stdenv build and thus if
it is modified will result in 59k rebuilds. Removing from stdenv reduces
rebuilds if libunistring is modified to 37k.
---
 pkgs/stdenv/darwin/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 6cc22dd8bb0d..dd5993b36695 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -1198,7 +1198,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               ld64.out
               libffi.out
               libtapi.out
-              libunistring.out
               libxml2.out
               ncurses.dev
               ncurses.man
