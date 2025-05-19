From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capacities: init at 1.48.7
Date: Mon, 19 May 2025 21:56:19 +0000
Message-ID: <360002.c2892382760@nixpkgs.nixlore.dev>
In-Reply-To: <360002@nixpkgs.nixlore.dev>
References: <360002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360002#issuecomment-2892382760
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well after another look, seems like this is uneeded:

```patch
diff --git a/pkgs/by-name/ca/capacities/package.nix b/pkgs/by-name/ca/capacities/package.nix
index 9ad10f15fba5..9d5244c11a01 100644
--- a/pkgs/by-name/ca/capacities/package.nix
+++ b/pkgs/by-name/ca/capacities/package.nix
@@ -18,7 +18,6 @@ let
   appimageContents = appimageTools.extractType2 {
     inherit
       pname
-      name
       src
       version
       ;
@@ -27,13 +26,11 @@ in
 appimageTools.wrapType2 {
   inherit
     pname
-    name
     src
     version
     ;
 
   extraInstallCommands = ''
-    mv $out/bin/${name} $out/bin/capacities
     source "${makeWrapper}/nix-support/setup-hook"
     wrapProgram $out/bin/capacities \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
@@ -45,8 +42,6 @@ appimageTools.wrapType2 {
     else
       # Install and modify the desktop file
       install -m 444 -D ${appimageContents}/capacities.desktop $out/share/applications/capacities.desktop
-      substituteInPlace $out/share/applications/capacities.desktop \
-        --replace-fail 'Exec=capacities' 'Exec=capacities'
     fi
 
     # Check for required icon file
```
