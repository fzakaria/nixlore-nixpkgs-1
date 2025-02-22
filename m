From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obj2tiles: init at 1.0.13
Date: Sat, 22 Feb 2025 13:59:48 +0000
Message-ID: <383590.c2676225351@nixpkgs.nixlore.dev>
In-Reply-To: <383590@nixpkgs.nixlore.dev>
References: <383590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383590#issuecomment-2676225351
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some suggestions that fix the package for me:
```diff
diff --git a/pkgs/by-name/ob/obj2tiles/package.nix b/pkgs/by-name/ob/obj2tiles/package.nix
index 4dbc3da982e8..58e6ad53ad92 100644
--- a/pkgs/by-name/ob/obj2tiles/package.nix
+++ b/pkgs/by-name/ob/obj2tiles/package.nix
@@ -1,27 +1,38 @@
-{ lib, buildDotnetModule, fetchFromGitHub, pkgs }:
+{
+  lib,
+  buildDotnetModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
 
-buildDotnetModule rec {
-  pname = "Obj2Tiles";
+buildDotnetModule (finalAttrs: {
+  pname = "obj2tiles";
   version = "1.0.13";
 
   src = fetchFromGitHub {
     owner = "OpenDroneMap";
     repo = "Obj2Tiles";
-    rev = version;
-    sha256 = "04hwipsbwvwg3y9y4chx1y9sywsyjwyqqcc0i5yfi1hmd430pcqql";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GLMLBmkVhuh8iYAxjD2XXnOvkw8dMuKTH49vvvSNHBI=";
   };
 
-  nativeBuildInputs = with pkgs; [ dotnetCorePackages.sdk_8_0_3xx ];
+  projectFile = "Obj2Tiles/Obj2Tiles.csproj";
+  nugetDeps = ./deps.json;
 
-  buildPhase = ''
-    cd Obj2Tiles
-    dotnet build -c Release
-  '';
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/Obj2Tiles";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
 
-  meta =  {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Converts OBJ files to OGC 3D tiles by performing splitting, decimation and conversion";
     homepage = "https://github.com/OpenDroneMap/Obj2Tiles";
-    license = lib.licenses.agplv3;
+    changelog = "https://github.com/OpenDroneMap/Obj2Tiles/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ mapperfr ];
+    mainProgram = "Obj2Tiles";
   };
-}
+})
```

The content of `deps.json`:
```json
[
  {
    "pname": "CommandLineParser",
    "version": "2.9.1",
    "hash": "sha256-ApU9y1yX60daSjPk3KYDBeJ7XZByKW8hse9NRZGcjeo="
  },
  {
    "pname": "Newtonsoft.Json",
    "version": "13.0.3",
    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
  },
  {
    "pname": "SixLabors.ImageSharp",
    "version": "3.1.5",
    "hash": "sha256-3UehX9T+I81nfgv2dTHlpoPgYzXFk7kHr1mmlQOCBfw="
  }
]
```
