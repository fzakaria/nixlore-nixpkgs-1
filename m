From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml: build defaultentry not bootstrap on 5.2+
Date: Tue, 05 Nov 2024 03:46:28 +0000
Message-ID: <353753.patch.d733ee5b24cb@nixpkgs.nixlore.dev>
In-Reply-To: <353753@nixpkgs.nixlore.dev>
References: <353753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353753/commits/d733ee5b24cb2b3f1e5c59194f0b1767699c487b
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building ocaml fails occasionally on aarch64-darwin. Using the
defaultentry target to build on ocaml 5.2 and greater may rectify this.
---
 pkgs/development/compilers/ocaml/generic.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index b40efbd32741..38795426bea2 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -105,7 +105,9 @@ stdenv.mkDerivation (args // {
   # sequential order among them as a single rule.
   makefile = ./Makefile.nixpkgs;
   buildFlags = if useNativeCompilers
-    then ["nixpkgs_world_bootstrap_world_opt"]
+    then [(if lib.versionOlder version "5.2"
+      then "nixpkgs_world_bootstrap_world_opt"
+      else "defaultentry")]
     else ["nixpkgs_world"];
   buildInputs = optional (lib.versionOlder version "4.07") ncurses
     ++ optionals useX11 [ libX11 xorgproto ];
