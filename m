From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/36] dotnet-sdk-setup-hook.sh: add linkNuGetPackagesAndSources
Date: Fri, 23 Aug 2024 17:55:02 +0000
Message-ID: <336824.patch.e6e2f9307e85@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/e6e2f9307e8526f854fe6374a92339bd7e7fad67
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linkNugetPackages and linkNuGetPackagesAndSources can now be disabled by
setting them to false.

linkNugetPackages will use _linkPackages, which is much faster.
---
 .../compilers/dotnet/dotnet-sdk-setup-hook.sh | 27 +++++++++++--------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
index 4b6246e80548..b36f3dfd7059 100644
--- a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
+++ b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
@@ -53,26 +53,31 @@ configureNuget() {
         fi
     done
 
-    if [[ -n ${linkNugetPackages-}
-        || -f .config/dotnet-tools.json
-        || -f dotnet-tools.json
-        || -f paket.dependencies ]]; then
-        for x in "${!_nugetInputs[@]}"; do
-            if [[ -d $x/share/nuget/packages ]]; then
-                @lndir@/bin/lndir -silent "$x/share/nuget/packages" "${NUGET_PACKAGES%/}"
-            fi
-        done
+    if [[ -f .config/dotnet-tools.json
+        || -f dotnet-tools.json ]]; then
+        : ${linkNugetPackages=1}
     fi
 
     if [[ -z ${keepNugetConfig-} && -f paket.dependencies ]]; then
-       sed -i "s:source .*:source $nugetSource:" paket.dependencies
-       sed -i "s:remote\:.*:remote\: $nugetSource:" paket.lock
+        sed -i "s:source .*:source $nugetSource:" paket.dependencies
+        sed -i "s:remote\:.*:remote\: $nugetSource:" paket.lock
+
+        : ${linkNuGetPackagesAndSources=1}
+    fi
 
+    if [[ -n ${linkNuGetPackagesAndSources-} ]]; then
        for x in "${!_nugetInputs[@]}"; do
            if [[ -d $x/share/nuget/source ]]; then
+               @lndir@/bin/lndir -silent "$x/share/nuget/packages" "${NUGET_PACKAGES%/}"
                @lndir@/bin/lndir -silent "$x/share/nuget/source" "${NUGET_PACKAGES%/}"
            fi
        done
+    elif [[ -n ${linkNugetPackages-} ]]; then
+        for x in "${!_nugetInputs[@]}"; do
+            if [[ -d $x/share/nuget/packages ]]; then
+                _linkPackages "$x/share/nuget/packages" "${NUGET_PACKAGES%/}"
+            fi
+        done
     fi
 
     # create a root nuget.config if one doesn't exist
