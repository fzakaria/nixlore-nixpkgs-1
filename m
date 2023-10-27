From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/48] substituteAll: correctly expose meta; pre/postInstall doesn't need to be in env
Date: Fri, 27 Oct 2023 11:34:16 +0000
Message-ID: <263773.patch.7a283a022630@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/7a283a022630b710948aad5ca7449f80e2942262
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pre/postInstall is explicitly handled in the builder. Also, `meta` is
regularly exposed and shouldn't be silently dropped.
---
 pkgs/build-support/substitute/substitute-all.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/substitute/substitute-all.nix b/pkgs/build-support/substitute/substitute-all.nix
index c85b673bb539..2fbe448256c2 100644
--- a/pkgs/build-support/substitute/substitute-all.nix
+++ b/pkgs/build-support/substitute/substitute-all.nix
@@ -1,6 +1,6 @@
 { stdenvNoCC }:
 
-args:
+args@{ postInstall ? "", preInstall ? "", meta ? {}, ... }:
 
 # see the substituteAll in the nixpkgs documentation for usage and constaints
 stdenvNoCC.mkDerivation {
@@ -9,5 +9,6 @@ stdenvNoCC.mkDerivation {
   inherit (args) src;
   preferLocalBuild = true;
   allowSubstitutes = false;
-  env = removeAttrs args ["name" "src" "meta"];
+  env = removeAttrs args ["name" "src" "meta" "postInstall" "preInstall"];
+  inherit meta preInstall postInstall;
 }
