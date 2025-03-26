From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] dotnetCorePackages.combinePackages: propagate darwin sandbox profile
Date: Wed, 26 Mar 2025 21:09:10 +0000
Message-ID: <393510.patch.6bcf98d2b38c@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/6bcf98d2b38c03db6c61a2673650754f9be87eef
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 649da5f9a268a69913936dad1e291c5813376502)
---
 .../compilers/dotnet/combine-packages.nix     | 97 ++++++++++---------
 1 file changed, 52 insertions(+), 45 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
index 6528fb3d56a1..845abf890ff3 100644
--- a/pkgs/development/compilers/dotnet/combine-packages.nix
+++ b/pkgs/development/compilers/dotnet/combine-packages.nix
@@ -20,50 +20,57 @@ assert lib.assertMsg ((builtins.length dotnetPackages) > 0) ''
         `with dotnetCorePackages; combinePackages [
             sdk_6_0 aspnetcore_7_0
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
