From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/36] dotnet-sdk-setup-hook: remove redundant quotes
Date: Fri, 23 Aug 2024 17:54:36 +0000
Message-ID: <336824.patch.b01ca646709b@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/b01ca646709b3db81f4db343d1995342119e2451
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
index fccf6b02aaeb..e9b150efad1f 100644
--- a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
+++ b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
@@ -5,7 +5,7 @@ export MSBUILDTERMINALLOGGER=false
 declare -Ag _nugetInputs
 
 addNugetInputs() {
-    if [[ -d "$1/share/nuget" ]]; then
+    if [[ -d $1/share/nuget ]]; then
         _nugetInputs[$1]=1
     fi
 }
@@ -53,7 +53,7 @@ configureNuget() {
         fi
     done
 
-    if [[ -n "${linkNugetPackages-}"
+    if [[ -n ${linkNugetPackages-}
         || -f .config/dotnet-tools.json
         || -f dotnet-tools.json
         || -f paket.dependencies ]]; then
