From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pwvucontrol: 0.4.2 -> 0.4.3
Date: Wed, 19 Jun 2024 16:03:14 +0000
Message-ID: <321062.patch.ca08c9b3841f@nixpkgs.nixlore.dev>
In-Reply-To: <321062@nixpkgs.nixlore.dev>
References: <321062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321062/commits/ca08c9b3841f78eb3f625d81bc5b99a54189ff07
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pwvucontrol/Cargo.lock |  2 +-
 .../applications/audio/pwvucontrol/default.nix | 18 +++++-------------
 2 files changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/audio/pwvucontrol/Cargo.lock b/pkgs/applications/audio/pwvucontrol/Cargo.lock
index c07b91890643..82df57eb5730 100644
--- a/pkgs/applications/audio/pwvucontrol/Cargo.lock
+++ b/pkgs/applications/audio/pwvucontrol/Cargo.lock
@@ -920,7 +920,7 @@ dependencies = [
 
 [[package]]
 name = "pwvucontrol"
-version = "0.1.0"
+version = "0.4.3"
 dependencies = [
  "anyhow",
  "futures",
diff --git a/pkgs/applications/audio/pwvucontrol/default.nix b/pkgs/applications/audio/pwvucontrol/default.nix
index f6733b1e4fdf..31cb91f177cf 100644
--- a/pkgs/applications/audio/pwvucontrol/default.nix
+++ b/pkgs/applications/audio/pwvucontrol/default.nix
@@ -10,12 +10,7 @@
 , rustPlatform
 , rustc
 , wrapGAppsHook4
-, cairo
-, gdk-pixbuf
-, glib
-, gtk4
 , libadwaita
-, pango
 , pipewire
 , wireplumber
 }:
@@ -34,13 +29,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "pwvucontrol";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "saivert";
     repo = "pwvucontrol";
     rev = version;
-    hash = "sha256-cWNWdCMk9hF8Nzq2UFBEKSx1zS8JlplMG7B5gv7BaZA=";
+    hash = "sha256-Y8/W0gPWWYatZ/voAX7iddEtmZ2/lIpcuBPNaH52WGQ=";
   };
 
   cargoDeps = rustPlatform.importCargoLock {
@@ -63,18 +58,15 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    cairo
-    gdk-pixbuf
-    glib
-    gtk4
     libadwaita
-    pango
     pipewire
     wireplumber_0_4
   ];
 
+  strictDeps = true;
+
   meta = with lib; {
-    description = "Pipewire Volume Control";
+    description = "Pipewire volume control applet";
     homepage = "https://github.com/saivert/pwvucontrol";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ figsoda Guanran928 ];
