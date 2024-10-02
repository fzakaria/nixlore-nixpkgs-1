From: "Mel Bourgeois" <mason.bourgeois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] beatsabermodmanager: add desktop file
Date: Wed, 02 Oct 2024 08:03:33 +0000
Message-ID: <345883.patch.fc4840bb4dbe@nixpkgs.nixlore.dev>
In-Reply-To: <345883@nixpkgs.nixlore.dev>
References: <345883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345883/commits/fc4840bb4dbe5ab886cb5e7e1e93f721836e3fca
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../be/beatsabermodmanager/package.nix        | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/by-name/be/beatsabermodmanager/package.nix b/pkgs/by-name/be/beatsabermodmanager/package.nix
index 42e1f738e470..5c7f1c0f56bd 100644
--- a/pkgs/by-name/be/beatsabermodmanager/package.nix
+++ b/pkgs/by-name/be/beatsabermodmanager/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildDotnetModule,
   fetchFromGitHub,
+  copyDesktopItems,
+  makeDesktopItem,
 
   dotnetCorePackages,
 
@@ -27,6 +29,8 @@ buildDotnetModule rec {
 
   dotnet-runtime = dotnetCorePackages.runtime_7_0;
 
+  nativeBuildInputs = [ copyDesktopItems ];
+
   projectFile = [ "BeatSaberModManager/BeatSaberModManager.csproj" ];
 
   executables = [ "BeatSaberModManager" ];
@@ -44,6 +48,26 @@ buildDotnetModule rec {
     ''--suffix PATH : "${lib.makeBinPath [ xdg-utils ]}"''
   ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      desktopName = "BeatSaberModManager";
+      name = "BeatSaberModManager";
+      exec = "BeatSaberModManager";
+      # icon = "osu!";
+      comment = meta.description;
+      type = "Application";
+      categories = [
+        "Game"
+        "Utility"
+      ];
+      mimeTypes = [
+        "x-scheme-handler/beatsaver"
+        "x-scheme-handler/modelsaber"
+        "x-scheme-handler/bsplaylist"
+      ];
+    })
+  ];
+
   meta = with lib; {
     description = "Yet another mod installer for Beat Saber, heavily inspired by ModAssistant";
     mainProgram = "BeatSaberModManager";
