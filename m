From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] buildDotnetGlobalTools: add finalAttrs support
Date: Thu, 05 Dec 2024 13:54:47 +0000
Message-ID: <362087.patch.1dc654bf6743@nixpkgs.nixlore.dev>
In-Reply-To: <362087@nixpkgs.nixlore.dev>
References: <362087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362087/commits/1dc654bf6743cd56ae337384929eff06b79e0152
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07a92bc00666ed8c9aaecaf2a50907d7ebbcbf01)
---
 .../build-dotnet-global-tool/default.nix      | 102 +++++++++---------
 1 file changed, 54 insertions(+), 48 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix b/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix
index 9d199a6d0a4e..4b8ad583d82d 100644
--- a/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix
@@ -3,65 +3,71 @@
   emptyDirectory,
   fetchNupkg,
   dotnet-sdk,
+  lib,
 }:
 
-{
-  pname,
-  version,
-  # Name of the nuget package to install, if different from pname
-  nugetName ? pname,
-  # Hash of the nuget package to install, will be given on first build
-  # nugetHash uses SRI hash and should be preferred
-  nugetHash ? "",
-  nugetSha256 ? "",
-  # Additional nuget deps needed by the tool package
-  nugetDeps ? (_: [ ]),
-  # Executables to wrap into `$out/bin`, same as in `buildDotnetModule`, but with
-  # a default of `pname` instead of null, to avoid auto-wrapping everything
-  executables ? pname,
-  # The dotnet runtime to use, dotnet tools need a full SDK to function
-  dotnet-runtime ? dotnet-sdk,
-  ...
-}@args:
+fnOrAttrs:
 
 buildDotnetModule (
-  args
-  // {
-    inherit
-      pname
-      version
-      dotnet-runtime
-      executables
-      ;
+  finalAttrs:
+  (
+    {
+      pname,
+      version,
+      # Name of the nuget package to install, if different from pname
+      nugetName ? pname,
+      # Hash of the nuget package to install, will be given on first build
+      # nugetHash uses SRI hash and should be preferred
+      nugetHash ? "",
+      nugetSha256 ? "",
+      # Additional nuget deps needed by the tool package
+      nugetDeps ? (_: [ ]),
+      # Executables to wrap into `$out/bin`, same as in `buildDotnetModule`, but with
+      # a default of `pname` instead of null, to avoid auto-wrapping everything
+      executables ? pname,
+      # The dotnet runtime to use, dotnet tools need a full SDK to function
+      dotnet-runtime ? dotnet-sdk,
+      ...
+    }@args:
+    args
+    // {
+      inherit
+        pname
+        version
+        dotnet-runtime
+        executables
+        ;
 
-    src = emptyDirectory;
+      src = emptyDirectory;
 
-    buildInputs = [
-      (fetchNupkg {
-        pname = nugetName;
-        inherit version;
-        sha256 = nugetSha256;
-        hash = nugetHash;
-        installable = true;
-      })
-    ];
+      buildInputs = [
+        (fetchNupkg {
+          pname = nugetName;
+          inherit version;
+          sha256 = nugetSha256;
+          hash = nugetHash;
+          installable = true;
+        })
+      ];
 
-    dotnetGlobalTool = true;
+      dotnetGlobalTool = true;
 
-    useDotnetFromEnv = true;
+      useDotnetFromEnv = true;
 
-    dontBuild = true;
+      dontBuild = true;
 
-    installPhase = ''
-      runHook preInstall
+      installPhase = ''
+        runHook preInstall
 
-      dotnet tool install --tool-path $out/lib/${pname} ${nugetName}
+        dotnet tool install --tool-path $out/lib/${pname} ${nugetName}
 
-      # remove files that contain nix store paths to temp nuget sources we made
-      find $out -name 'project.assets.json' -delete
-      find $out -name '.nupkg.metadata' -delete
+        # remove files that contain nix store paths to temp nuget sources we made
+        find $out -name 'project.assets.json' -delete
+        find $out -name '.nupkg.metadata' -delete
 
-      runHook postInstall
-    '';
-  }
+        runHook postInstall
+      '';
+    }
+  )
+    (if lib.isFunction fnOrAttrs then fnOrAttrs finalAttrs else fnOrAttrs)
 )
