From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vrcx: Provide dotnet at runtime
Date: Sun, 27 Apr 2025 00:37:23 +0000
Message-ID: <402174.patch.f5717f435a16@nixpkgs.nixlore.dev>
In-Reply-To: <402174@nixpkgs.nixlore.dev>
References: <402174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402174/commits/f5717f435a16c9f5424cf9ffda88a4963a5125e0
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrcx/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
index 547c4b383476..9d3d36e24c59 100644
--- a/pkgs/by-name/vr/vrcx/package.nix
+++ b/pkgs/by-name/vr/vrcx/package.nix
@@ -12,6 +12,7 @@
 let
   pname = "vrcx";
   version = "2025.03.01";
+  dotnet = dotnetCorePackages.dotnet_9;
   electron = electron_34;
 
   src = fetchFromGitHub {
@@ -27,11 +28,12 @@ let
     inherit version src;
     pname = "${pname}-backend";
 
-    nugetDeps = ./deps.json;
-    dotnet-sdk = dotnetCorePackages.dotnet_9.sdk;
-    dotnet-runtime = dotnetCorePackages.dotnet_9.runtime;
+    dotnet-sdk = dotnet.sdk;
+    dotnet-runtime = dotnet.runtime;
     projectFile = "Dotnet/VRCX-Electron.csproj";
 
+    nugetDeps = ./deps.json;
+
     installPhase = ''
       runHook preInstall
 
@@ -73,9 +75,11 @@ buildNpmPackage {
     mkdir -p $out/share/vrcx/resources/app.asar.unpacked/build
     cp -r ${backend} "$out/share/vrcx/resources/app.asar.unpacked/build/Electron"
 
-    makeWrapper '${electron}/bin/electron' "$out/bin/vrcx" \
-      --add-flags "$out/share/vrcx/resources/app.asar" \
-      --set NODE_ENV production
+    makeWrapper '${electron}/bin/electron' "$out/bin/vrcx"  \
+      --add-flags "$out/share/vrcx/resources/app.asar"      \
+      --set NODE_ENV production                             \
+      --set DOTNET_ROOT ${dotnet.runtime}/share/dotnet      \
+      --prefix PATH : ${lib.makeBinPath [ dotnet.runtime ]}
 
     install -Dm644 VRCX.png "$out/share/icons/hicolor/256x256/apps/vrcx.png"
 
