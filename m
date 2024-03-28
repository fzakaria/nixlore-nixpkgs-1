From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] toml11: use ninja
Date: Thu, 28 Mar 2024 01:40:06 +0000
Message-ID: <299625.patch.ad60d65dad7e@nixpkgs.nixlore.dev>
In-Reply-To: <299625@nixpkgs.nixlore.dev>
References: <299625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299625/commits/ad60d65dad7efe748f6672864b9315052f4fe8d3
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a lot of C++ in the tests, it makes sense to build them in parallel.
---
 pkgs/development/libraries/toml11/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/toml11/default.nix b/pkgs/development/libraries/toml11/default.nix
index aa93039da650..2088a7b95d3c 100644
--- a/pkgs/development/libraries/toml11/default.nix
+++ b/pkgs/development/libraries/toml11/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , fetchpatch
 , cmake
+, ninja
 , boost
 }:
 
@@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    ninja
   ];
 
   checkInputs = [
