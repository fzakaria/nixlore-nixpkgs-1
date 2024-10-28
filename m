From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] onlyoffice-desktopeditors: cleanup
Date: Mon, 28 Oct 2024 14:49:48 +0000
Message-ID: <351906.patch.e31f62694877@nixpkgs.nixlore.dev>
In-Reply-To: <351906@nixpkgs.nixlore.dev>
References: <351906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351906/commits/e31f62694877434a58d79c95af82c2b4619a713b
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

substituteInPlace --replace is deprecated
---
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index b167606f1c6c..d2e0f96b9db4 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -141,7 +141,7 @@ let
       done;
 
       substituteInPlace $out/bin/onlyoffice-desktopeditors \
-        --replace "/opt/onlyoffice/" "$out/share/"
+        --replace-fail "/opt/onlyoffice/" "$out/share/"
 
       ln -s $out/share/desktopeditors/DesktopEditors $out/bin/DesktopEditors
 
@@ -180,7 +180,7 @@ buildFHSEnv {
     ln -s ${derivation}/share/icons $out/share
     cp -r ${derivation}/share/applications $out/share
     substituteInPlace $out/share/applications/onlyoffice-desktopeditors.desktop \
-        --replace "/usr/bin/onlyoffice-desktopeditors" "$out/bin/onlyoffice-desktopeditors"
+        --replace-fail "/usr/bin/onlyoffice-desktopeditors" "$out/bin/onlyoffice-desktopeditors"
   '';
 
   passthru.updateScript = ./update.sh;
