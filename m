From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lz4: separate binaries and libraries
Date: Sun, 09 Jun 2024 12:03:53 +0000
Message-ID: <318512.patch.6772b7822fbb@nixpkgs.nixlore.dev>
In-Reply-To: <318512@nixpkgs.nixlore.dev>
References: <318512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318512/commits/6772b7822fbbfad90ff2a84d9f17e9e6ad0b0424
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/tools/compression/lz4/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
index 8b530025811c..5eac9b4b102f 100644
--- a/pkgs/tools/compression/lz4/default.nix
+++ b/pkgs/tools/compression/lz4/default.nix
@@ -21,8 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     valgrind
   ];
 
-  # TODO(@Ericson2314): Separate binaries and libraries
-  outputs = [ "bin" "out" "dev" ];
+  outputs = [ "dev" "lib" "man" "out" ];
 
   patches = [
     (fetchpatch { # https://github.com/lz4/lz4/pull/1162
