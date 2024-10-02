From: "Mel Bourgeois" <mason.bourgeois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] beatsabermodmanager: add icon
Date: Wed, 02 Oct 2024 08:03:35 +0000
Message-ID: <345883.patch.8dd05d4c03b2@nixpkgs.nixlore.dev>
In-Reply-To: <345883@nixpkgs.nixlore.dev>
References: <345883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345883/commits/8dd05d4c03b27eaf41d7ff5b6a934c0aa6a089ab
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beatsabermodmanager/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/beatsabermodmanager/package.nix b/pkgs/by-name/be/beatsabermodmanager/package.nix
index 5e13c23cb8b6..a1585a39cfd9 100644
--- a/pkgs/by-name/be/beatsabermodmanager/package.nix
+++ b/pkgs/by-name/be/beatsabermodmanager/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   copyDesktopItems,
   makeDesktopItem,
+  iconConvTools,
 
   dotnetCorePackages,
 
@@ -29,7 +30,10 @@ buildDotnetModule rec {
 
   dotnet-runtime = dotnetCorePackages.runtime_7_0;
 
-  nativeBuildInputs = [ copyDesktopItems ];
+  nativeBuildInputs = [
+    copyDesktopItems
+    iconConvTools
+  ];
 
   projectFile = [ "BeatSaberModManager/BeatSaberModManager.csproj" ];
 
@@ -48,13 +52,21 @@ buildDotnetModule rec {
     ''--suffix PATH : "${lib.makeBinPath [ xdg-utils ]}"''
   ];
 
+  fixupPhase = ''
+    runHook preFixup
+
+    icoFileToHiColorTheme $out/lib/beatsabermodmanager/Resources/Icons/Icon.ico beatsabermodmanager $out
+
+    runHook postFixup
+  '';
+
   desktopItems =
     [
       (makeDesktopItem {
         name = "BeatSaberModManager";
         desktopName = "BeatSaberModManager";
         exec = "BeatSaberModManager";
-        # icon = "osu!";
+        icon = "beatsabermodmanager";
         comment = meta.description;
         type = "Application";
         categories = [
