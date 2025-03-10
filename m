From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] varia: fix missing dependencies
Date: Mon, 10 Mar 2025 16:20:04 +0000
Message-ID: <388737.patch.544c3e3791d1@nixpkgs.nixlore.dev>
In-Reply-To: <388737@nixpkgs.nixlore.dev>
References: <388737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388737/commits/544c3e3791d1c2f2429589b31ad7c6cc39846207
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/varia/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/va/varia/package.nix b/pkgs/by-name/va/varia/package.nix
index d6a19bbd71ab..dbdfca27386e 100644
--- a/pkgs/by-name/va/varia/package.nix
+++ b/pkgs/by-name/va/varia/package.nix
@@ -10,6 +10,7 @@
   wrapGAppsHook4,
   desktop-file-utils,
   libadwaita,
+  ffmpeg,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -27,6 +28,8 @@ python3Packages.buildPythonApplication rec {
   postPatch = ''
     substituteInPlace src/varia-py.in \
       --replace-fail 'aria2cexec = sys.argv[1]' 'aria2cexec = "${lib.getExe aria2}"'
+    substituteInPlace src/varia-py.in \
+      --replace-fail 'ffmpegexec = sys.argv[2]' 'ffmpegexec = "${lib.getExe ffmpeg}"'
   '';
 
   nativeBuildInputs = [
@@ -45,6 +48,7 @@ python3Packages.buildPythonApplication rec {
   propagatedBuildInputs = with python3Packages; [
     pygobject3
     aria2p
+    yt-dlp
   ];
 
   postInstall = ''
