From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] buildDotnetGlobalTool: format with nixfmt
Date: Thu, 05 Dec 2024 13:54:46 +0000
Message-ID: <362087.patch.f0c70a5f77de@nixpkgs.nixlore.dev>
In-Reply-To: <362087@nixpkgs.nixlore.dev>
References: <362087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362087/commits/f0c70a5f77de060275cf896ec396e3d9c29dae61
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3463d22cd84e38697e9d43a4953ff84c3ce9074a)
---
 .../build-dotnet-global-tool/default.nix      | 84 +++++++++++--------
 1 file changed, 49 insertions(+), 35 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix b/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix
index 2177000c3627..9d199a6d0a4e 100644
--- a/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix
@@ -1,53 +1,67 @@
-{ buildDotnetModule, emptyDirectory, fetchNupkg, dotnet-sdk }:
+{
+  buildDotnetModule,
+  emptyDirectory,
+  fetchNupkg,
+  dotnet-sdk,
+}:
 
-{ pname
-, version
+{
+  pname,
+  version,
   # Name of the nuget package to install, if different from pname
-, nugetName ? pname
+  nugetName ? pname,
   # Hash of the nuget package to install, will be given on first build
   # nugetHash uses SRI hash and should be preferred
-, nugetHash ? ""
-, nugetSha256 ? ""
+  nugetHash ? "",
+  nugetSha256 ? "",
   # Additional nuget deps needed by the tool package
-, nugetDeps ? (_: [])
+  nugetDeps ? (_: [ ]),
   # Executables to wrap into `$out/bin`, same as in `buildDotnetModule`, but with
   # a default of `pname` instead of null, to avoid auto-wrapping everything
-, executables ? pname
+  executables ? pname,
   # The dotnet runtime to use, dotnet tools need a full SDK to function
-, dotnet-runtime ? dotnet-sdk
-, ...
-} @ args:
+  dotnet-runtime ? dotnet-sdk,
+  ...
+}@args:
 
-buildDotnetModule (args // {
-  inherit pname version dotnet-runtime executables;
+buildDotnetModule (
+  args
+  // {
+    inherit
+      pname
+      version
+      dotnet-runtime
+      executables
+      ;
 
-  src = emptyDirectory;
+    src = emptyDirectory;
 
-  buildInputs = [
-    (fetchNupkg {
-      pname = nugetName;
-      inherit version;
-      sha256 = nugetSha256;
-      hash = nugetHash;
-      installable = true;
-    })
-  ];
+    buildInputs = [
+      (fetchNupkg {
+        pname = nugetName;
+        inherit version;
+        sha256 = nugetSha256;
+        hash = nugetHash;
+        installable = true;
+      })
+    ];
 
-  dotnetGlobalTool = true;
+    dotnetGlobalTool = true;
 
-  useDotnetFromEnv = true;
+    useDotnetFromEnv = true;
 
-  dontBuild = true;
+    dontBuild = true;
 
-  installPhase = ''
-    runHook preInstall
+    installPhase = ''
+      runHook preInstall
 
-    dotnet tool install --tool-path $out/lib/${pname} ${nugetName}
+      dotnet tool install --tool-path $out/lib/${pname} ${nugetName}
 
-    # remove files that contain nix store paths to temp nuget sources we made
-    find $out -name 'project.assets.json' -delete
-    find $out -name '.nupkg.metadata' -delete
+      # remove files that contain nix store paths to temp nuget sources we made
+      find $out -name 'project.assets.json' -delete
+      find $out -name '.nupkg.metadata' -delete
 
-    runHook postInstall
-  '';
-})
+      runHook postInstall
+    '';
+  }
+)
