From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/36] dotnet-sdk-setup-hook: move nuget configuration from dotnetBuildModule
Date: Fri, 23 Aug 2024 17:54:38 +0000
Message-ID: <336824.patch.773cc0de74eb@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/773cc0de74eb1a11fbce86a107de7d4cb995cdb4
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hooks/dotnet-configure-hook.sh               | 12 ------------
 pkgs/development/compilers/dotnet/common.nix     |  3 ++-
 .../compilers/dotnet/dotnet-sdk-setup-hook.sh    | 16 ++++++++++++++++
 3 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
index 37c815e004e3..4e08534f992e 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
@@ -38,18 +38,6 @@ dotnetConfigureHook() {
         done
     }
 
-    find -iname nuget.config -print0 | while IFS= read -rd "" config; do
-        if [[ -n "${keepNugetConfig-}" ]]; then
-            # If we're keeping the existing configs, we'll add _nix everywhere,
-            # in case sources are cleared.
-            dotnet nuget add source "$nugetSource" -n _nix --configfile "$config"
-        else
-            # This will allow everything to fall through to our config in the
-            # build root. Deleting them causes some build failures.
-            xq -xi '.configuration={}' "$config"
-        fi
-    done
-
     if [[ -f .config/dotnet-tools.json || -f dotnet-tools.json ]]; then
         dotnet tool restore
     fi
diff --git a/pkgs/development/compilers/dotnet/common.nix b/pkgs/development/compilers/dotnet/common.nix
index 8ed6de7e3736..491b8c0ff272 100644
--- a/pkgs/development/compilers/dotnet/common.nix
+++ b/pkgs/development/compilers/dotnet/common.nix
@@ -17,6 +17,7 @@
 , lndir
 , substituteAll
 , nugetPackageHook
+, xmlstarlet
 }: type: args: stdenv.mkDerivation (finalAttrs: args // {
   doInstallCheck = true;
 
@@ -30,7 +31,7 @@
     ./dotnet-setup-hook.sh
   ] ++ lib.optional (type == "sdk") (substituteAll {
     src = ./dotnet-sdk-setup-hook.sh;
-    inherit lndir;
+    inherit lndir xmlstarlet;
   });
 
   propagatedBuildInputs =
diff --git a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
index 2a600e073891..770b5abec6f6 100644
--- a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
+++ b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
@@ -42,6 +42,7 @@ createNugetDirs() {
     fi
 
     dotnet nuget add source "$nugetSource" -n _nix
+    nugetConfig=$PWD/nuget.config
 }
 
 configureNuget() {
@@ -57,6 +58,21 @@ configureNuget() {
         fi
     done
 
+    find -iname nuget.config -print0 | while IFS= read -rd "" config; do
+        if [[ -n ${keepNugetConfig-} ]]; then
+            # If we're keeping the existing configs, we'll add _nix everywhere,
+            # in case sources are cleared.
+            dotnet nuget add source "$nugetSource" -n _nix --configfile "$config"
+        else
+            # This will allow everything to fall through to our config in the
+            # build root. Deleting them causes some build failures.
+            @xmlstarlet@/bin/xmlstarlet \
+                ed --inplace \
+                -d '//configuration/*' \
+                "$config"
+        fi
+    done
+
     if [[ -n ${linkNugetPackages-}
         || -f .config/dotnet-tools.json
         || -f dotnet-tools.json
