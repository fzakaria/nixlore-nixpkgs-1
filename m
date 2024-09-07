From: "Maren van Otterdijk" <maren.van.otterdijk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] swi-prolog: prevent git from running during extraPacks install
Date: Sat, 07 Sep 2024 14:37:25 +0000
Message-ID: <340314.patch.f6c72271415d@nixpkgs.nixlore.dev>
In-Reply-To: <340314@nixpkgs.nixlore.dev>
References: <340314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340314/commits/f6c72271415dc39f6044e57c65b8c0c7e3fe8bf9
X-GitHub-Login: matko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swi-prolog/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
index 56932f5d3595..31bfd5a5bab4 100644
--- a/pkgs/development/compilers/swi-prolog/default.nix
+++ b/pkgs/development/compilers/swi-prolog/default.nix
@@ -72,7 +72,7 @@ let
     "option 'extraLibraries' removed - use 'with*' options (e.g., 'withJava'), or overrideAttrs to inject extra build dependencies";
 
   packInstall = swiplPath: pack:
-    ''${swiplPath}/bin/swipl -g "pack_install(${pack}, [package_directory(\"${swiplPath}/lib/swipl/extra-pack\"), silent(true), interactive(false)])." -t "halt."
+    ''${swiplPath}/bin/swipl -g "pack_install(${pack}, [package_directory(\"${swiplPath}/lib/swipl/extra-pack\"), silent(true), interactive(false), git(false)])." -t "halt."
     '';
   withGui' = withGui && !stdenv.isDarwin;
   optionalDependencies = []
