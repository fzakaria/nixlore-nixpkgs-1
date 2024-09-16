From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unibilium: 2.1.1 -> 2.1.2
Date: Mon, 16 Sep 2024 20:30:47 +0000
Message-ID: <342390.patch.7984c1d03bb8@nixpkgs.nixlore.dev>
In-Reply-To: <342390@nixpkgs.nixlore.dev>
References: <342390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342390/commits/7984c1d03bb87548ca8565dee2889e610e55d40a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/neovim/unibilium/releases/tag/v2.1.2
---
 pkgs/development/libraries/unibilium/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/unibilium/default.nix b/pkgs/development/libraries/unibilium/default.nix
index f2e2e27b35d7..66e7a8d3843f 100644
--- a/pkgs/development/libraries/unibilium/default.nix
+++ b/pkgs/development/libraries/unibilium/default.nix
@@ -1,21 +1,20 @@
-{ stdenv, lib, fetchFromGitHub, libtool, pkg-config, perl, ncurses }:
+{ stdenv, lib, fetchFromGitHub, libtool, pkg-config, perl, ncurses, autoreconfHook }:
 
 stdenv.mkDerivation rec {
   pname = "unibilium";
-  version = "2.1.1";
+  version = "2.1.2";
 
   src = fetchFromGitHub {
     owner = "neovim";
     repo = "unibilium";
     rev = "v${version}";
-    sha256 = "sha256-A/WECvma7u/Mmecvzi0cP168dt4v+zwC8CiFBkqWezA=";
+    sha256 = "sha256-6bFZtR8TUZJembRBj6wUUCyurUdsn3vDGnCzCti/ESc=";
   };
 
-  makeFlags = [ "PREFIX=$(out)" "LIBTOOL=${libtool}/bin/libtool" ];
-
   strictDeps = true;
+  enableParallelBuilding = true;
 
-  nativeBuildInputs = [ pkg-config perl libtool ];
+  nativeBuildInputs = [ autoreconfHook pkg-config perl libtool ];
   buildInputs = [ ncurses ];
 
   meta = with lib; {
