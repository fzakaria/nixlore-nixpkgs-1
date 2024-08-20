From: "c0dingDom" <deman.mails@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update to latest stable 3.0.14
Date: Tue, 20 Aug 2024 17:48:19 +0000
Message-ID: <336120.patch.eec18a887123@nixpkgs.nixlore.dev>
In-Reply-To: <336120@nixpkgs.nixlore.dev>
References: <336120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336120/commits/eec18a8871231a346e7b1e3d83e68e2493f09f5c
X-GitHub-Login: c0dingDom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/joplin-desktop/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/joplin-desktop/default.nix b/pkgs/applications/misc/joplin-desktop/default.nix
index 7127d83c6584..aae3ae27c9cf 100644
--- a/pkgs/applications/misc/joplin-desktop/default.nix
+++ b/pkgs/applications/misc/joplin-desktop/default.nix
@@ -2,7 +2,7 @@
 
 let
   pname = "joplin-desktop";
-  version = "2.14.17";
+  version = "3.0.14";
 
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "Unsupported system: ${system}";
@@ -10,15 +10,15 @@ let
   suffix = {
     x86_64-linux = ".AppImage";
     x86_64-darwin = ".dmg";
-    aarch64-darwin = "-arm64.dmg";
+    aarch64-darwin = "-arm64.DMG";
   }.${system} or throwSystem;
 
   src = fetchurl {
     url = "https://github.com/laurent22/joplin/releases/download/v${version}/Joplin-${version}${suffix}";
     sha256 = {
-      x86_64-linux = "sha256-u4wEchyljurmwVZsRnmUBITZUR6SxDxyGczZjXNsJkg=";
-      x86_64-darwin = "sha256-KjNwAnJZGX/DvHDPw15vGlSbJ47s6YT59EalARt1mx4=";
-      aarch64-darwin = "sha256-OYpsHPI+7riMVNAp2JpBlmdFdJUSNqNvBmeYHDw6yzY=";
+      x86_64-linux = "sha256-9/PfpuUAbFUIU9/3yMQV4jZEPm/eQ3UcNwwE/wvfloM=";
+      x86_64-darwin = "sha256-FOs0oZ3bLoJyalN91/LALMSgU/rkbBpjcnf6fRkQktg=";
+      aarch64-darwin = "sha256-FRuRdYXy/3mjB4UcuowWSVx3yfVm3MSsdE+elphnEtc=";
     }.${system} or throwSystem;
   };
 
