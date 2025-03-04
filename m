From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] godot_4-mono: remove dotnet-sdk_6 dependency
Date: Tue, 04 Mar 2025 15:13:14 +0000
Message-ID: <387031.patch.02b55413d65d@nixpkgs.nixlore.dev>
In-Reply-To: <387031@nixpkgs.nixlore.dev>
References: <387031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387031/commits/02b55413d65deb9b4f2819948e9f7bcc68b645c9
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/4/default.nix |  5 ++---
 pkgs/development/tools/godot/4/deps.json   | 10 ++++++++++
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/godot/4/default.nix b/pkgs/development/tools/godot/4/default.nix
index b7d62e05a848..9ca551663b38 100644
--- a/pkgs/development/tools/godot/4/default.nix
+++ b/pkgs/development/tools/godot/4/default.nix
@@ -3,7 +3,6 @@
   autoPatchelfHook,
   buildPackages,
   dbus,
-  dotnet-sdk_6,
   dotnetCorePackages,
   fetchFromGitHub,
   fontconfig,
@@ -146,7 +145,7 @@ let
       pkg-config
     ];
 
-    buildInputs = lib.optionals withMono dotnet-sdk_6.packages;
+    buildInputs = lib.optionals withMono dotnet-sdk.packages;
 
     nativeBuildInputs =
       [
@@ -274,7 +273,7 @@ stdenv.mkDerivation (
         runtimeIds = map (system: dotnetCorePackages.systemToDotnetRid system) old.meta.platforms;
         buildInputs =
           old.buildInputs
-          ++ lib.concatLists (lib.attrValues (lib.getAttrs runtimeIds dotnet-sdk_6.targetPackages));
+          ++ lib.concatLists (lib.attrValues (lib.getAttrs runtimeIds dotnet-sdk.targetPackages));
       };
     } attrs
   else
diff --git a/pkgs/development/tools/godot/4/deps.json b/pkgs/development/tools/godot/4/deps.json
index fbd5eccc024a..b1a4b925a867 100644
--- a/pkgs/development/tools/godot/4/deps.json
+++ b/pkgs/development/tools/godot/4/deps.json
@@ -29,6 +29,11 @@
     "version": "1.0.9",
     "hash": "sha256-7c5TRZ594tr1Fj5fNiXtPI0pcBuyX/3eU4x+it6Yzew="
   },
+  {
+    "pname": "Microsoft.AspNetCore.App.Ref",
+    "version": "6.0.36",
+    "hash": "sha256-9jDkWbjw/nd8yqdzVTagCuqr6owJ/DUMi4BlUZT4hWU="
+  },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
     "version": "1.1.1",
@@ -224,6 +229,11 @@
     "version": "17.7.1",
     "hash": "sha256-ySyNpRodd6R6qKnGrgwLYaiHZga2GL0fQARrYGIFa6k="
   },
+  {
+    "pname": "Microsoft.NETCore.App.Ref",
+    "version": "6.0.36",
+    "hash": "sha256-9LZgVoIFF8qNyUu8kdJrYGLutMF/cL2K82HN2ywwlx8="
+  },
   {
     "pname": "Microsoft.NETCore.Platforms",
     "version": "1.0.1",
