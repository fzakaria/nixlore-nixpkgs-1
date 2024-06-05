From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] [wip] bmake: reenable test opt-chdir
Date: Wed, 05 Jun 2024 14:00:03 +0000
Message-ID: <317464.patch.894ea3e43997@nixpkgs.nixlore.dev>
In-Reply-To: <317464@nixpkgs.nixlore.dev>
References: <317464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317464/commits/894ea3e43997d0a8e8b72833d27b491960e325ca
X-GitHub-Login: thom-cameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bm/bmake/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/bm/bmake/package.nix b/pkgs/by-name/bm/bmake/package.nix
index 130d78628225..6eebe5fb5d9e 100644
--- a/pkgs/by-name/bm/bmake/package.nix
+++ b/pkgs/by-name/bm/bmake/package.nix
@@ -48,14 +48,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Disabled tests:
   # * directive-export{,-gmake}: another failure related to TZ variables
-  # * opt-chdir: ofborg complains about it somehow
   # * opt-keep-going-indirect: not yet known
   # * varmod-localtime: musl doesn't support TZDIR and this test relies on
   #   impure, implicit paths
   env.BROKEN_TESTS = builtins.concatStringsSep " " [
     "directive-export"
     "directive-export-gmake"
-    "opt-chdir" # works on my machine -- AndersonTorres
     "opt-keep-going-indirect"
     "varmod-localtime"
   ];
