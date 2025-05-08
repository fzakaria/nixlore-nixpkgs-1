From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! dotnetFixupHook: fix runtimeDeps on darwin
Date: Thu, 08 May 2025 15:12:30 +0000
Message-ID: <405280.patch.307439775f3d@nixpkgs.nixlore.dev>
In-Reply-To: <405280@nixpkgs.nixlore.dev>
References: <405280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405280/commits/307439775f3d1cf95e6da63ee1f511073d5405ce
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/build-dotnet-module/hooks/default.nix           | 1 +
 .../dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh  | 7 +------
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
index a30b1b19fef7..5bc28e777704 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
@@ -49,6 +49,7 @@
         which
         coreutils
       ];
+      libraryPathName = if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
     };
   } ./dotnet-fixup-hook.sh;
 }
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
index cc1416412e55..151c0615d485 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
@@ -12,6 +12,7 @@ fi
 wrapDotnetProgram() {
     local -r dotnetRuntime=@dotnetRuntime@
     local -r wrapperPath=@wrapperPath@
+    local -r libraryPathName=@libraryPathName@
 
     local -r dotnetFromEnvScript='dotnetFromEnv() {
     local dotnetPath
@@ -33,12 +34,6 @@ dotnetFromEnv'
     local dotnetRuntimeDepsFlags=()
     if (( ${#dotnetRuntimeDepsArray[@]} > 0 )); then
         local libraryPathArray=("${dotnetRuntimeDepsArray[@]/%//lib}")
-        local libraryPathName
-        if [[ "$OSTYPE" == "darwin"* ]]; then
-            libraryPathName="DYLD_LIBRARY_PATH"
-        else
-            libraryPathName="LD_LIBRARY_PATH"
-        fi
         local OLDIFS="$IFS" IFS=':'
         dotnetRuntimeDepsFlags+=("--suffix" "$libraryPathName" ":" "${libraryPathArray[*]}")
         IFS="$OLDIFS"
