From: =?utf-8?q?Mart=C3=ADn_Cigorraga?= <cig0.github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notesnook: 2.6.1 -> 3.0.4
Date: Wed, 15 May 2024 23:53:31 +0000
Message-ID: <312066.patch.f9ae2ed6b84d@nixpkgs.nixlore.dev>
In-Reply-To: <312066@nixpkgs.nixlore.dev>
References: <312066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312066/commits/f9ae2ed6b84d6d8dba61051be510e425839ed71d
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/notesnook/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/notesnook/default.nix b/pkgs/applications/misc/notesnook/default.nix
index 7742a54c6c0c..1244c5279e0b 100644
--- a/pkgs/applications/misc/notesnook/default.nix
+++ b/pkgs/applications/misc/notesnook/default.nix
@@ -1,8 +1,9 @@
+
 { lib, stdenv, appimageTools, fetchurl, undmg }:
 
 let
   pname = "notesnook";
-  version = "2.6.1";
+  version = "3.0.4";
 
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "Unsupported system: ${system}";
@@ -16,9 +17,9 @@ let
   src = fetchurl {
     url = "https://github.com/streetwriters/notesnook/releases/download/v${version}/notesnook_${suffix}";
     hash = {
-      x86_64-linux = "sha256-PLHP1Q4+xcHyr0323K4BD+oH57SspsrAcxRe/C6RFDU=";
-      x86_64-darwin = "sha256-gOUL3qLSM+/pr519Gc0baUtbmhA40lG6XzuCRyGILkc=";
-      aarch64-darwin = "sha256-d1nXdCv1mK4+4Gef1upIkHS3J2d9qzTLXbBWabsJwpw=";
+      x86_64-linux = "sha256-hgTtsxSiK38Ef/MDkTAgBXOZacCmyoBvcqwXZn3+n9U=";
+      x86_64-darwin = "sha256-ifKOGELkcU4t8a6SMzWDIShbYkVo2TgQqZVHV0GYOEs=";
+      aarch64-darwin = "sha256-10LGMzR66VQIJjV6Sa1sISArU2ZSUKXumn7T+QAQw8Y=";
     }.${system} or throwSystem;
   };
 
@@ -52,7 +53,7 @@ let
       install -Dm444 ${appimageContents}/notesnook.desktop -t $out/share/applications
       install -Dm444 ${appimageContents}/notesnook.png -t $out/share/pixmaps
       substituteInPlace $out/share/applications/notesnook.desktop \
-        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
+        --replace-quiet 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
     '';
   };
 
