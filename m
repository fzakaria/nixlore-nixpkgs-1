From: "Hraban" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libcs50: fixDarwinDylibNames hook on darwin
Date: Sat, 30 Mar 2024 13:47:51 +0000
Message-ID: <300242.patch.eaaea27c085d@nixpkgs.nixlore.dev>
In-Reply-To: <300242@nixpkgs.nixlore.dev>
References: <300242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300242/commits/eaaea27c085d0c496f35ea8018bea119ee73706c
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the shared library install names on Darwin to make them linkable by absolute path without special fixup when creating the final binary.
---
 pkgs/development/libraries/libcs50/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libcs50/default.nix b/pkgs/development/libraries/libcs50/default.nix
index 14c8190ccbf2..a2625b3fab52 100644
--- a/pkgs/development/libraries/libcs50/default.nix
+++ b/pkgs/development/libraries/libcs50/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib, stdenv, fetchFromGitHub, fixDarwinDylibNames }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcs50";
@@ -11,6 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-A4CEU5wfwykVTDIsKZnQ8co+6RwBGYGZEZxRFzQTKBI=";
   };
 
+  nativeBuildInputs = lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];
+
   installPhase = ''
     runHook preInstall
     mkdir $out
