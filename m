From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeplane: disable parallel building
Date: Wed, 09 Oct 2024 15:37:48 +0000
Message-ID: <347517.patch.dfc2c3447280@nixpkgs.nixlore.dev>
In-Reply-To: <347517@nixpkgs.nixlore.dev>
References: <347517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347517/commits/dfc2c3447280678bbd987d17f95ad92d388cc266
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should fix #346419
---
 pkgs/by-name/fr/freeplane/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fr/freeplane/package.nix b/pkgs/by-name/fr/freeplane/package.nix
index 83a59347f933..28c8f589a99f 100644
--- a/pkgs/by-name/fr/freeplane/package.nix
+++ b/pkgs/by-name/fr/freeplane/package.nix
@@ -40,6 +40,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   gradleFlags = [ "-Dorg.gradle.java.home=${jdk}" "-x" "test" ];
 
+  # share/freeplane/core/org.freeplane.core/META-INF doesn't
+  # always get generated with parallel building enabled
+  enableParallelBuilding = false;
+
   preBuild = "mkdir -p freeplane/build";
 
   gradleBuildTask = "build";
