From: "Alister Hood" <alister.hood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] softmaker-office: 2021.1032 -> 2024.1218
Date: Sun, 18 Aug 2024 17:01:01 +0000
Message-ID: <335639.patch.8c6ef3a55d40@nixpkgs.nixlore.dev>
In-Reply-To: <335639@nixpkgs.nixlore.dev>
References: <335639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335639/commits/8c6ef3a55d4010740e31d348fad268050ce77f91
X-GitHub-Login: AlisterH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

freeoffice: 2021.1054 -> 2024.1218
---
 pkgs/applications/office/softmaker/freeoffice.nix       | 6 +++---
 pkgs/applications/office/softmaker/generic.nix          | 5 ++++-
 pkgs/applications/office/softmaker/softmaker_office.nix | 6 +++---
 3 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/office/softmaker/freeoffice.nix b/pkgs/applications/office/softmaker/freeoffice.nix
index 4e731de72d18..86afea5393a7 100644
--- a/pkgs/applications/office/softmaker/freeoffice.nix
+++ b/pkgs/applications/office/softmaker/freeoffice.nix
@@ -5,9 +5,9 @@
   # overridable. This is useful when the upstream archive was replaced
   # and nixpkgs is not in sync yet.
 , officeVersion ? {
-  version = "1054";
-  edition = "2021";
-  hash = "sha256-dqmJUm0Qi1/GzGrI4OCHo1LwQ5KxMwZZw5EsYTMF6XU=";
+  version = "1218";
+  edition = "2024";
+  hash = "sha256-uHF90gFAlLSVSX+H9d6l9ZMecI+/ynFRl2Z1n3MHeNQ=";
 }
 
 , ... } @ args:
diff --git a/pkgs/applications/office/softmaker/generic.nix b/pkgs/applications/office/softmaker/generic.nix
index 0cdbe16e1133..182b913a50a8 100644
--- a/pkgs/applications/office/softmaker/generic.nix
+++ b/pkgs/applications/office/softmaker/generic.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, autoPatchelfHook, makeDesktopItem, makeWrapper, copyDesktopItems
 
   # Dynamic Libraries
-, curl, libGL, libX11, libXext, libXmu, libXrandr, libXrender
+, curl, glib, gst_all_1, libGL, libX11, libXext, libXmu, libXrandr, libXrender
 
   # For fixing up execution of /bin/ls, which is necessary for
   # product unlocking.
@@ -33,6 +33,9 @@ in stdenv.mkDerivation {
 
   buildInputs = [
     curl
+    glib
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
     libGL
     libX11
     libXext
diff --git a/pkgs/applications/office/softmaker/softmaker_office.nix b/pkgs/applications/office/softmaker/softmaker_office.nix
index 68f92c74a87c..5bdb339e9051 100644
--- a/pkgs/applications/office/softmaker/softmaker_office.nix
+++ b/pkgs/applications/office/softmaker/softmaker_office.nix
@@ -6,9 +6,9 @@
   # Softmaker Office or when the upstream archive was replaced and
   # nixpkgs is not in sync yet.
 , officeVersion ? {
-  version = "1032";
-  edition = "2021";
-  hash = "sha256-LchSqLVBdkmWJQ8hCEvtwRPgIUSDE0URKPzCkEexGbc=";
+  version = "1218";
+  edition = "2024";
+  hash = "sha256-Nqu2WpWuffMvpnvpeEtG31uBRbjatDmSzzJbxMwyP84=";
 }
 
 , ... } @ args:
