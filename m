From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncurses: fix source download
Date: Wed, 27 Dec 2023 09:09:10 +0000
Message-ID: <277063.patch.7a2a9dbc092e@nixpkgs.nixlore.dev>
In-Reply-To: <277063@nixpkgs.nixlore.dev>
References: <277063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277063/commits/7a2a9dbc092e336f5cb4a439ab7191ad38428433
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ncurses/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index 2cfe41956a4b..ef6592def8ad 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -19,7 +19,10 @@ stdenv.mkDerivation rec {
   pname = "ncurses" + lib.optionalString (abiVersion == "5") "-abi5-compat";
 
   src = fetchurl {
-    url = "https://invisible-island.net/archives/ncurses/current/ncurses-${ver}-${patchver}.tgz";
+    # https://github.com/ThomasDickey/ncurses-snapshots/archive/refs/tags/v6_3_20220507.tar.gz
+    # has the same source code, but the archive differs. Since we're using
+    # fetchurl, we use archive.org here, keeping the hash and avoiding rebuilds
+    url = "https://web.archive.org/web/20230313165752/https://invisible-island.net/archives/ncurses/current/ncurses-${ver}-${patchver}.tgz";
     sha256 = "02y4n4my5qqhw3fdhdjv1zc9xpyglzlzmzjwq2zcwbwv738255ja";
   };
 
