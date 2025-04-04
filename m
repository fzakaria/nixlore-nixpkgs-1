From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pavucontrol: remove libpressureaudio build input
Date: Fri, 04 Apr 2025 21:14:17 +0000
Message-ID: <396127.patch.9bf1c6850bdb@nixpkgs.nixlore.dev>
In-Reply-To: <396127@nixpkgs.nixlore.dev>
References: <396127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396127/commits/9bf1c6850bdb4d8cf65811941bf8e8562764f6f8
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libpressureaudio` is an alternative to `libpulseaudio` which is also
present in the build inputs. Since the latter is listed earlier, it
shadows the `libpressureaudio` during pkg-config lookup which means that
it's unused. This just bloats the closure for no reason.
---
 pkgs/by-name/pa/pavucontrol/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pa/pavucontrol/package.nix b/pkgs/by-name/pa/pavucontrol/package.nix
index a7ca399e4946..bb0c09158d8c 100644
--- a/pkgs/by-name/pa/pavucontrol/package.nix
+++ b/pkgs/by-name/pa/pavucontrol/package.nix
@@ -15,7 +15,6 @@
   wrapGAppsHook4,
   meson,
   ninja,
-  libpressureaudio,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.optionals withLibcanberra libcanberra-gtk3)
     json-glib
     adwaita-icon-theme
-    libpressureaudio
   ];
 
   nativeBuildInputs = [
