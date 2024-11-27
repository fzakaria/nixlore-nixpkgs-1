From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk8: fix build with GCC 14
Date: Wed, 27 Nov 2024 07:57:16 +0000
Message-ID: <359522.patch.41f52f8a0578@nixpkgs.nixlore.dev>
In-Reply-To: <359522@nixpkgs.nixlore.dev>
References: <359522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359522/commits/41f52f8a0578715ba2e9efdfb8c657d0fcbabb45
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index b18e9679c107..43ce3e68612d 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -443,6 +443,11 @@ stdenv.mkDerivation (finalAttrs: {
               "-std=gnu++98"
               "-Wno-error"
             ]
+            ++ [
+              # error by default in GCC 14
+              "-Wno-error=int-conversion"
+              "-Wno-error=incompatible-pointer-types"
+            ]
           );
 
       NIX_LDFLAGS = lib.concatStringsSep " " (
