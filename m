From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dotnetFixupHook: fix runtimeDeps on darwin
Date: Thu, 08 May 2025 15:12:29 +0000
Message-ID: <405280.patch.b3bf03d316d7@nixpkgs.nixlore.dev>
In-Reply-To: <405280@nixpkgs.nixlore.dev>
References: <405280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405280/commits/b3bf03d316d78b9f13601f5d76d4e0665ccf0d8f
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
index 8d4315350ad5..cc1416412e55 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
@@ -33,8 +33,14 @@ dotnetFromEnv'
     local dotnetRuntimeDepsFlags=()
     if (( ${#dotnetRuntimeDepsArray[@]} > 0 )); then
         local libraryPathArray=("${dotnetRuntimeDepsArray[@]/%//lib}")
+        local libraryPathName
+        if [[ "$OSTYPE" == "darwin"* ]]; then
+            libraryPathName="DYLD_LIBRARY_PATH"
+        else
+            libraryPathName="LD_LIBRARY_PATH"
+        fi
         local OLDIFS="$IFS" IFS=':'
-        dotnetRuntimeDepsFlags+=("--suffix" "LD_LIBRARY_PATH" ":" "${libraryPathArray[*]}")
+        dotnetRuntimeDepsFlags+=("--suffix" "$libraryPathName" ":" "${libraryPathArray[*]}")
         IFS="$OLDIFS"
     fi
 
