From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] dotnetCorePackages.combinePackages: propagate darwin sandbox profile
Date: Thu, 20 Mar 2025 12:42:28 +0000
Message-ID: <391557.patch.649da5f9a268@nixpkgs.nixlore.dev>
In-Reply-To: <391557@nixpkgs.nixlore.dev>
References: <391557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391557/commits/649da5f9a268a69913936dad1e291c5813376502
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dotnet/combine-packages.nix     | 97 ++++++++++---------
 1 file changed, 52 insertions(+), 45 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
index 4c9e868dc4f5..d040faab1069 100644
--- a/pkgs/development/compilers/dotnet/combine-packages.nix
+++ b/pkgs/development/compilers/dotnet/combine-packages.nix
@@ -20,50 +20,57 @@ assert lib.assertMsg ((builtins.length dotnetPackages) > 0) ''
         `with dotnetCorePackages; combinePackages [
             sdk_9_0 aspnetcore_8_0
          ];`'';
-mkWrapper "sdk" (buildEnv {
-  name = "dotnet-combined";
-  paths = dotnetPackages;
-  pathsToLink = map (x: "/share/dotnet/${x}") [
-    "host"
-    "packs"
-    "sdk"
-    "sdk-manifests"
-    "shared"
-    "templates"
-  ];
-  ignoreCollisions = true;
-  nativeBuildInputs = [ makeWrapper ];
-  postBuild =
-    ''
-      mkdir -p "$out"/share/dotnet
-      cp "${cli}"/share/dotnet/dotnet $out/share/dotnet
-      cp -R "${cli}"/nix-support "$out"/
-      mkdir "$out"/bin
-      ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
-    ''
-    + lib.optionalString (cli ? man) ''
-      ln -s ${cli.man} $man
-    '';
-  passthru = {
-    pname = "dotnet";
-    version = "combined";
-    inherit (cli) icu;
+mkWrapper "sdk" (
+  (buildEnv {
+    name = "dotnet-combined";
+    paths = dotnetPackages;
+    pathsToLink = map (x: "/share/dotnet/${x}") [
+      "host"
+      "packs"
+      "sdk"
+      "sdk-manifests"
+      "shared"
+      "templates"
+    ];
+    ignoreCollisions = true;
+    nativeBuildInputs = [ makeWrapper ];
+    postBuild =
+      ''
+        mkdir -p "$out"/share/dotnet
+        cp "${cli}"/share/dotnet/dotnet $out/share/dotnet
+        cp -R "${cli}"/nix-support "$out"/
+        mkdir "$out"/bin
+        ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
+      ''
+      + lib.optionalString (cli ? man) ''
+        ln -s ${cli.man} $man
+      '';
+    passthru = {
+      pname = "dotnet";
+      version = "combined";
+      inherit (cli) icu;
 
-    versions = lib.catAttrs "version" dotnetPackages;
-    packages = lib.concatLists (lib.catAttrs "packages" dotnetPackages);
-    targetPackages = lib.zipAttrsWith (_: lib.concatLists) (
-      lib.catAttrs "targetPackages" dotnetPackages
-    );
-  };
+      versions = lib.catAttrs "version" dotnetPackages;
+      packages = lib.concatLists (lib.catAttrs "packages" dotnetPackages);
+      targetPackages = lib.zipAttrsWith (_: lib.concatLists) (
+        lib.catAttrs "targetPackages" dotnetPackages
+      );
+    };
 
-  meta = {
-    description = "${cli.meta.description or "dotnet"} (combined)";
-    inherit (cli.meta)
-      homepage
-      license
-      mainProgram
-      maintainers
-      platforms
-      ;
-  };
-})
+    meta = {
+      description = "${cli.meta.description or "dotnet"} (combined)";
+      inherit (cli.meta)
+        homepage
+        license
+        mainProgram
+        maintainers
+        platforms
+        ;
+    };
+  }).overrideAttrs
+    {
+      propagatedSandboxProfile = toString (
+        lib.unique (lib.concatLists (lib.catAttrs "__propagatedSandboxProfile" dotnetPackages))
+      );
+    }
+)
