From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] dotnetCorePackages.fetchNupkg: add override mechanism
Date: Fri, 06 Sep 2024 02:13:03 +0000
Message-ID: <339953.patch.1f6cd35f5efa@nixpkgs.nixlore.dev>
In-Reply-To: <339953@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953/commits/1f6cd35f5efa75edfcd8172f010eee71741e45ff
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/fetch-nupkg/default.nix            | 99 ++++++++++---------
 .../dotnet/fetch-nupkg/overrides.nix          |  9 ++
 2 files changed, 61 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/build-support/dotnet/fetch-nupkg/overrides.nix

diff --git a/pkgs/build-support/dotnet/fetch-nupkg/default.nix b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
index 031a8d50207a..07f1f2fc617f 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/default.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
@@ -6,6 +6,8 @@
   unzip,
   patchNupkgs,
   nugetPackageHook,
+  callPackage,
+  overrides ? callPackage ./overrides.nix { },
 }:
 {
   pname,
@@ -15,61 +17,64 @@
   url ? "https://www.nuget.org/api/v2/package/${pname}/${version}",
   installable ? false,
 }:
-stdenvNoCC.mkDerivation rec {
-  inherit pname version;
+let
+  package = stdenvNoCC.mkDerivation rec {
+    inherit pname version;
 
-  src = fetchurl {
-    name = "${pname}.${version}.nupkg";
-    # There is no need to verify whether both sha256 and hash are
-    # valid here, because nuget-to-nix does not generate a deps.nix
-    # containing both.
-    inherit
-      url
-      sha256
-      hash
-      version
-      ;
-  };
+    src = fetchurl {
+      name = "${pname}.${version}.nupkg";
+      # There is no need to verify whether both sha256 and hash are
+      # valid here, because nuget-to-nix does not generate a deps.nix
+      # containing both.
+      inherit
+        url
+        sha256
+        hash
+        version
+        ;
+    };
 
-  nativeBuildInputs = [
-    unzip
-    patchNupkgs
-    nugetPackageHook
-  ];
+    nativeBuildInputs = [
+      unzip
+      patchNupkgs
+      nugetPackageHook
+    ];
 
-  unpackPhase = ''
-    runHook preUnpack
+    unpackPhase = ''
+      runHook preUnpack
 
-    unzip -nqd source $src
-    chmod -R +rw source
-    cd source
+      unzip -nqd source $src
+      chmod -R +rw source
+      cd source
 
-    runHook postUnpack
-  '';
+      runHook postUnpack
+    '';
 
-  prePatch = ''
-    shopt -s nullglob
-    local dir
-    for dir in tools runtimes/*/native; do
-      [[ ! -d "$dir" ]] || chmod -R +x "$dir"
-    done
-    rm -rf .signature.p7s
-  '';
+    prePatch = ''
+      shopt -s nullglob
+      local dir
+      for dir in tools runtimes/*/native; do
+        [[ ! -d "$dir" ]] || chmod -R +x "$dir"
+      done
+      rm -rf .signature.p7s
+    '';
 
-  installPhase = ''
-    runHook preInstall
+    installPhase = ''
+      runHook preInstall
 
-    dir=$out/share/nuget/packages/${lib.toLower pname}/${lib.toLower version}
-    mkdir -p $dir
-    cp -r . $dir
-    echo {} > "$dir"/.nupkg.metadata
+      dir=$out/share/nuget/packages/${lib.toLower pname}/${lib.toLower version}
+      mkdir -p $dir
+      cp -r . $dir
+      echo {} > "$dir"/.nupkg.metadata
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
-  preFixup = ''
-    patch-nupkgs $out/share/nuget/packages
-  '';
+    preFixup = ''
+      patch-nupkgs $out/share/nuget/packages
+    '';
 
-  createInstallableNugetSource = installable;
-}
+    createInstallableNugetSource = installable;
+  };
+in
+overrides.${pname} or lib.id package
diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
new file mode 100644
index 000000000000..f00e41fb1fad
--- /dev/null
+++ b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
@@ -0,0 +1,9 @@
+{ autoPatchelfHook }:
+{
+  # e.g.
+  # "Package.Id" =
+  #   package:
+  #   package.overrideAttrs (old: {
+  #     buildInputs = old.buildInputs or [ ] ++ [ hello ];
+  #   });
+}
