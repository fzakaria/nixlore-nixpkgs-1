From: "Prunkles" <prunkles.dreemurr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildDotnetModule: Set NuGet.config path explicitly
Date: Sat, 30 Dec 2023 12:14:07 +0000
Message-ID: <277713.patch.2ef1fbeb11ca@nixpkgs.nixlore.dev>
In-Reply-To: <277713@nixpkgs.nixlore.dev>
References: <277713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277713/commits/2ef1fbeb11ca3fa0c350ba31c3b998a4e116bcc6
X-GitHub-Login: Prunkles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is already a nuget config in the current directory starting with 'n' (e.g. lowercase 'nuget.config'), then it will be used instead of the custom one.
---
 .../hooks/dotnet-configure-hook.sh            | 29 ++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
index c046fc3c306b..cca44c10a264 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
@@ -13,21 +13,11 @@ dotnetConfigureHook() {
         local -r parallelFlag="--disable-parallel"
     fi
 
-    dotnetRestore() {
-        local -r project="${1-}"
-        env dotnet restore ${project-} \
-            -p:ContinuousIntegrationBuild=true \
-            -p:Deterministic=true \
-            --runtime "@runtimeId@" \
-            --source "@nugetSource@/lib" \
-            ${parallelFlag-} \
-            ${dotnetRestoreFlags[@]} \
-            ${dotnetFlags[@]}
-    }
+    nugetConfigFile="./NuGet.config"
 
     # Generate a NuGet.config file to make sure everything,
     # including things like <Sdk /> dependencies, is restored from the proper source
-cat <<EOF > "./NuGet.config"
+cat <<EOF > "$nugetConfigFile"
 <?xml version="1.0" encoding="utf-8"?>
 <configuration>
   <packageSources>
@@ -37,13 +27,26 @@ cat <<EOF > "./NuGet.config"
 </configuration>
 EOF
 
+    dotnetRestore() {
+        local -r project="${1-}"
+        env dotnet restore ${project-} \
+            --configfile "$nugetConfigFile" \
+            -p:ContinuousIntegrationBuild=true \
+            -p:Deterministic=true \
+            --runtime "@runtimeId@" \
+            --source "@nugetSource@/lib" \
+            ${parallelFlag-} \
+            ${dotnetRestoreFlags[@]} \
+            ${dotnetFlags[@]}
+    }
+
     # Patch paket.dependencies and paket.lock (if found) to use the proper source. This ensures
     # paket restore works correctly
     # We use + instead of / in sed to avoid problems with slashes
     find -name paket.dependencies -exec sed -i 's+source .*+source @nugetSource@/lib+g' {} \;
     find -name paket.lock -exec sed -i 's+remote:.*+remote: @nugetSource@/lib+g' {} \;
 
-    env dotnet tool restore --add-source "@nugetSource@/lib"
+    env dotnet tool restore --configfile "$nugetConfigFile" --add-source "@nugetSource@/lib"
 
     (( "${#projectFile[@]}" == 0 )) && dotnetRestore
 
