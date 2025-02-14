From: "Fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obs-studio-plugins.obs-pipewire-audio-capture: 1.1.5 -> 1.2.0
Date: Fri, 14 Feb 2025 14:18:31 +0000
Message-ID: <382062.patch.adbf994b8612@nixpkgs.nixlore.dev>
In-Reply-To: <382062@nixpkgs.nixlore.dev>
References: <382062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382062/commits/adbf994b8612d66422ca9d27bf403eb27d287e7c
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-pipewire-audio-capture.nix          | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix b/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix
index dc03e00a192e..fefdefc8eb4f 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix
@@ -8,16 +8,15 @@
   pipewire,
   pkg-config,
 }:
-
 stdenv.mkDerivation rec {
   pname = "obs-pipewire-audio-capture";
-  version = "1.1.5";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "dimtpap";
     repo = pname;
     rev = version;
-    sha256 = "sha256-qYHU0m+jz/mQmjleITnzxNkTio5ir8dFkHKfmY4l0Es=";
+    sha256 = "sha256-nkd/AoMsEUUxQQH5CjbnPbNwAwkd1y6j2nCa1GIAFPs=";
   };
 
   nativeBuildInputs = [
@@ -31,13 +30,17 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DCMAKE_INSTALL_LIBDIR=/lib"
+    "-DCMAKE_INSTALL_LIBDIR=./lib"
+    "-DCMAKE_INSTALL_DATADIR=./usr"
   ];
 
   meta = with lib; {
     description = "Audio device and application capture for OBS Studio using PipeWire";
     homepage = "https://github.com/dimtpap/obs-pipewire-audio-capture";
-    maintainers = with maintainers; [ Elinvention ];
+    maintainers = with maintainers; [
+      Elinvention
+      fazzi
+    ];
     license = licenses.gpl2Plus;
     platforms = [
       "x86_64-linux"
