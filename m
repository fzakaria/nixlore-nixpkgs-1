From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt.lxqt-build-tools: remove unused dependency on pcre
Date: Sat, 10 May 2025 12:56:04 +0000
Message-ID: <405885.patch.71f07d6854ee@nixpkgs.nixlore.dev>
In-Reply-To: <405885@nixpkgs.nixlore.dev>
References: <405885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405885/commits/71f07d6854ee13808a981b50243e11fd57fc298a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repository lists no references to pcre.
`nix-check-deps` flags pcre as unused and the build succeeds without it.
---
 pkgs/desktops/lxqt/lxqt-build-tools/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/lxqt/lxqt-build-tools/default.nix b/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
index 556901cbad0e..5c5631e48587 100644
--- a/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  pcre,
   qtbase,
   glib,
   perl,
@@ -46,7 +45,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     qtbase
     glib
-    pcre
   ];
 
   propagatedBuildInputs = [
