From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.stdenv: drop libtapi from allowedRequisites
Date: Tue, 18 Feb 2025 13:43:44 +0000
Message-ID: <383110.patch.e0e12010414f@nixpkgs.nixlore.dev>
In-Reply-To: <383110@nixpkgs.nixlore.dev>
References: <383110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383110/commits/e0e12010414f7976a58ddc1a1e883b0bf5af00a1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ld64 no longer links against libtapi, so dropping it from the bootstrap
saves an unnecessary build.
---
 pkgs/stdenv/darwin/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index dd5993b36695..af32a7e549cd 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -287,7 +287,6 @@ let
       coreutils
       gmp
       gnugrep
-      libtapi
       openssl
       pcre2
       xar
@@ -1197,7 +1196,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               ld64.lib
               ld64.out
               libffi.out
-              libtapi.out
               libxml2.out
               ncurses.dev
               ncurses.man
