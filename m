From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] industrializer: enable Pulse backend, fix and enable strictDeps
Date: Mon, 14 Apr 2025 06:45:35 +0000
Message-ID: <398504.patch.794a9f5ea12c@nixpkgs.nixlore.dev>
In-Reply-To: <398504@nixpkgs.nixlore.dev>
References: <398504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398504/commits/794a9f5ea12c3f917fa5a121f746c2af18dd21ec
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/industrializer/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/industrializer/package.nix b/pkgs/by-name/in/industrializer/package.nix
index a17f3c448964..0a5e4ea4154b 100644
--- a/pkgs/by-name/in/industrializer/package.nix
+++ b/pkgs/by-name/in/industrializer/package.nix
@@ -6,10 +6,12 @@
   audiofile,
   autoconf,
   automake,
+  gettext,
   gnome2,
   gtk2,
   libGL,
   libjack2,
+  libpulseaudio,
   libtool,
   libxml2,
   pkg-config,
@@ -27,6 +29,10 @@ stdenv.mkDerivation rec {
     pkg-config
     autoconf
     automake
+    gettext # autopoint
+    libxml2 # AM_PATH_XML2
+    alsa-lib # AM_PATH_ALSA
+    libtool
   ];
 
   buildInputs = [
@@ -36,10 +42,12 @@ stdenv.mkDerivation rec {
     gtk2
     libGL
     libjack2
-    libtool
     libxml2
+    libpulseaudio
   ];
 
+  strictDeps = true;
+
   preConfigure = "./autogen.sh";
 
   meta = {
