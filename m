From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] !fixup Address PR feedback part 1
Date: Mon, 22 Apr 2024 08:38:26 +0000
Message-ID: <305952.patch.ffac0b2e4236@nixpkgs.nixlore.dev>
In-Reply-To: <305952@nixpkgs.nixlore.dev>
References: <305952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305952/commits/ffac0b2e423629d4044df019ddeb020207bce599
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathemagix/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mathemagix/package.nix b/pkgs/by-name/ma/mathemagix/package.nix
index 2ec22aa98da4..52a9a7a8cd8b 100644
--- a/pkgs/by-name/ma/mathemagix/package.nix
+++ b/pkgs/by-name/ma/mathemagix/package.nix
@@ -10,16 +10,18 @@
   mpfr,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mathemagix";
   version = "11126";
 
   src = fetchsvn {
     url = "https://subversion.renater.fr/anonscm/svn/mmx/";
-    rev = 11126;
+    rev = finalAttrs.version;
     hash = "sha256-AFnYd5oFg/wgaHPjfZmqXNljEpoFW4h6f3UG+KZauEs=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     readline
     ncurses
@@ -42,4 +44,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ drupol ];
     platforms = lib.platforms.linux;
   };
-}
+})
