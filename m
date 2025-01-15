From: "Joseph Finlayson" <joseph.finlayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] simplenote: fail if cannot substitute in place
Date: Wed, 15 Jan 2025 07:53:33 +0000
Message-ID: <373955.patch.db50502bc4fc@nixpkgs.nixlore.dev>
In-Reply-To: <373955@nixpkgs.nixlore.dev>
References: <373955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373955/commits/db50502bc4fcaaefd9c8a47be7c6d0aeda936761
X-GitHub-Login: josephfinlayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplenote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
index dec6df9fffdf..b69ea4cc3b69 100644
--- a/pkgs/by-name/si/simplenote/package.nix
+++ b/pkgs/by-name/si/simplenote/package.nix
@@ -23,7 +23,7 @@ appimageTools.wrapType2 {
   extraInstallCommands = ''
     install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace-warn 'Exec=AppRun' 'Exec=${pname}'
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
 
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
@@ -36,7 +36,7 @@ appimageTools.wrapType2 {
     ];
 
   desktopItems = [
-  makeDesktopItem
+    makeDesktopItem
     {
       name = pname;
       exec = pname;
