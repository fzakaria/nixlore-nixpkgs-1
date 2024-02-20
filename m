From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openloco: 23.02 -> 24.01.1
Date: Tue, 20 Feb 2024 21:03:21 +0000
Message-ID: <290275.patch.38d5b1999f7b@nixpkgs.nixlore.dev>
In-Reply-To: <290275@nixpkgs.nixlore.dev>
References: <290275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290275/commits/38d5b1999f7becd6290a58d756da2f9c0a464053
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change build fails on `master` against `gcc-13` as
https://hydra.nixos.org/build/249063416:

    In file included from /build/source/src/OpenLoco/src/CommandLine.cpp:1:
    /build/source/src/OpenLoco/src/CommandLine.h:28:23: error: 'uint16_t' was not declared in this scope
       28 |         std::optional<uint16_t> port{};
          |                       ^~~~~~~~
---
 pkgs/games/openloco/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/openloco/default.nix b/pkgs/games/openloco/default.nix
index c884c39dafa2..52dbf17685c9 100644
--- a/pkgs/games/openloco/default.nix
+++ b/pkgs/games/openloco/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , SDL2
 , cmake
+, fmt
 , libpng
 , libzip
 , openal
@@ -13,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "openloco";
-  version = "23.02";
+  version = "24.01.1";
 
   src = fetchFromGitHub {
     owner = "OpenLoco";
     repo = "OpenLoco";
     rev = "v${version}";
-    hash = "sha256-35g7tnKez4tnTdZzavfU+X8f3btFG6EbLkU+cqL6Qek=";
+    hash = "sha256-QkJmJGObp5irk66SSGTxjydcp3sPaCbxcjcU3XGTVfo=";
   };
 
   # the upstream build process determines the version tag from git; since we
@@ -40,6 +41,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     SDL2
+    fmt
     libpng
     libzip
     openal
