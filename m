From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ncdu_1: 1.18.1 -> 1.22
Date: Sun, 01 Jun 2025 00:57:53 +0000
Message-ID: <412790.patch.5700cf774199@nixpkgs.nixlore.dev>
In-Reply-To: <412790@nixpkgs.nixlore.dev>
References: <412790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412790/commits/5700cf7741993986f528d08ee0792201353c2169
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://dev.yorhel.nl/ncdu/changes
(cherry picked from commit 1b71ecce98809f9cbacfb968775e293675b8e657)
---
 pkgs/tools/misc/ncdu/1.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ncdu/1.nix b/pkgs/tools/misc/ncdu/1.nix
index fde4411d393c..d69ac1e952de 100644
--- a/pkgs/tools/misc/ncdu/1.nix
+++ b/pkgs/tools/misc/ncdu/1.nix
@@ -2,18 +2,21 @@
   lib,
   stdenv,
   fetchurl,
+  pkg-config,
   ncurses,
 }:
 
 stdenv.mkDerivation rec {
   pname = "ncdu";
-  version = "1.18.1";
+  version = "1.22";
 
   src = fetchurl {
     url = "https://dev.yorhel.nl/download/${pname}-${version}.tar.gz";
-    sha256 = "sha256-fA+h6ynYWq7UuhdBZL27jwEbXDkNAXxX1mj8cjEzJAU=";
+    sha256 = "sha256-CtbAltwE1RIFgRBHYMAbj06X1BkdbJ73llT6PGkaF2s=";
   };
 
+  nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [ ncurses ];
 
   meta = with lib; {
