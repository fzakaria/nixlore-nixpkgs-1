From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] supercell-wx: use replaceVars instead of substituteAll
Date: Tue, 01 Apr 2025 20:24:28 +0000
Message-ID: <395275.patch.78a0cd852f4d@nixpkgs.nixlore.dev>
In-Reply-To: <395275@nixpkgs.nixlore.dev>
References: <395275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395275/commits/78a0cd852f4dea005858981de8258a6929fd62bc
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supercell-wx/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
index a13e18c80c5c..4ee9dfbe87f1 100644
--- a/pkgs/by-name/su/supercell-wx/package.nix
+++ b/pkgs/by-name/su/supercell-wx/package.nix
@@ -26,7 +26,7 @@
   qt6,
   tbb_2021_11,
   tracy,
-  substituteAll,
+  replaceVars,
   python3,
 }:
 let
@@ -94,9 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # These are for Nix compatibility {{{
     ./patches/use-find-package.patch # Replace some vendored dependencies with Nix provided versions
-    (substituteAll {
+    (replaceVars ./patches/skip-git-versioning.patch {
       # Skip tagging build with git version, and substitute it with the src revision (still uses current year timestamp)
-      src = ./patches/skip-git-versioning.patch;
       rev = finalAttrs.src.rev;
     })
     # Prevents using some Qt scripts that seemed to break the install step. Fixes missing link to some targets.
