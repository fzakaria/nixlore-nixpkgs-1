From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jalv: 1.6.6 -> 1.6.8
Date: Sun, 08 Sep 2024 21:57:16 +0000
Message-ID: <340608.patch.f1bd6a701304@nixpkgs.nixlore.dev>
In-Reply-To: <340608@nixpkgs.nixlore.dev>
References: <340608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340608/commits/f1bd6a701304c72ce09320292034fe1829adcc01
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/jalv/default.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/jalv/default.nix b/pkgs/applications/audio/jalv/default.nix
index b17460e4e2e7..b8726503e396 100644
--- a/pkgs/applications/audio/jalv/default.nix
+++ b/pkgs/applications/audio/jalv/default.nix
@@ -1,18 +1,24 @@
-{ lib, stdenv, fetchurl, gtk2, libjack2, lilv, lv2, pkg-config, python3
-, serd, sord , sratom, suil, wafHook }:
+{ lib, stdenv, fetchurl, meson, ninja, pkg-config, wrapGAppsHook3
+, gtk2, gtk3, libjack2, lilv, lv2, serd, sord , sratom, suil
+}:
 
 stdenv.mkDerivation  rec {
   pname = "jalv";
-  version = "1.6.6";
+  version = "1.6.8";
 
   src = fetchurl {
-    url = "https://download.drobilla.net/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-ktFBeBtmQ3MgfDQ868XpuM7UYfryb9zLld8AB7BjnhY=";
+    url = "https://download.drobilla.net/${pname}-${version}.tar.xz";
+    hash = "sha256-7a53sSgOpE1MCytzJobe/TcP3iXtHaKJiW2fU7b8FeE=";
   };
 
-  nativeBuildInputs = [ pkg-config wafHook ];
-  buildInputs = [
-    gtk2 libjack2 lilv lv2 python3 serd sord sratom suil
+  nativeBuildInputs = [ meson ninja pkg-config wrapGAppsHook3 ];
+  buildInputs = [ gtk2 gtk3 libjack2 lilv lv2 serd sord sratom suil ];
+
+  mesonFlags = [
+    "-Dgtk2=enabled"
+    "-Dgtk3=enabled"
+    "-Dqt5=disabled"
+    "-Dportaudio=disabled" # portaudio and jack are mutually exclusive
   ];
 
   meta = with lib; {
