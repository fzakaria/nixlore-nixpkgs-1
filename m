From: "DataHearth" <dev@antoine-langlois.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] insomnia: 8.6.1 -> 9.0.0
Date: Sat, 25 May 2024 05:04:54 +0000
Message-ID: <314495.patch.bdb02086517a@nixpkgs.nixlore.dev>
In-Reply-To: <314495@nixpkgs.nixlore.dev>
References: <314495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314495/commits/bdb02086517adf37742feb57f8abf75f930edd8a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aac727eef0ffb6c5db016a1c00a4dbbf937bf0ca)
---
 pkgs/development/web/insomnia/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/web/insomnia/default.nix b/pkgs/development/web/insomnia/default.nix
index 29c5e7ffd65d..d46a098e89f9 100644
--- a/pkgs/development/web/insomnia/default.nix
+++ b/pkgs/development/web/insomnia/default.nix
@@ -6,16 +6,16 @@
 }:
 let
   pname = "insomnia";
-  version = "8.6.1";
+  version = "9.0.0";
 
   src = fetchurl {
     x86_64-darwin = {
       url = "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.dmg";
-      hash = "sha256-4Y6e5cQ9J0enp2teXVNCvrjbhH130op45BVxZxA74JE";
+      hash = "sha256-QIArPdThQcNTUgrXpWP8JHaZfrZ/6ztekIvzFdoWjsY=";
     };
     x86_64-linux = {
       url = "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.AppImage";
-      hash = lib.fakeHash;
+      hash = "sha256-2UiqopYmNxnDcIqQMn/H89ugvOtTWkHH4LrmKkQErSs=";
     };
   }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
 
@@ -57,7 +57,7 @@ if stdenv.isDarwin then stdenv.mkDerivation {
     mv Insomnia.app $out/Applications/
     runHook postInstall
   '';
-} else {
+} else appimageTools.wrapType2 {
   inherit pname version src meta;
 
   extraInstallCommands = let
@@ -65,13 +65,11 @@ if stdenv.isDarwin then stdenv.mkDerivation {
       inherit pname version src;
     };
   in ''
-    # Replace version from binary name
-    mv $out/bin/${pname}-${version} $out/bin/${pname}
     # Install XDG Desktop file and its icon
     install -Dm444 ${appimageContents}/insomnia.desktop -t $out/share/applications
     install -Dm444 ${appimageContents}/insomnia.png -t $out/share/pixmaps
     # Replace wrong exec statement in XDG Desktop file
     substituteInPlace $out/share/applications/insomnia.desktop \
-        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=insomnia'
+        --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=insomnia'
   '';
 }
