From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] audiobookshelf: use built-in mechanism to skip binaries check
Date: Mon, 02 Sep 2024 12:28:00 +0000
Message-ID: <338993.patch.047dd2576c99@nixpkgs.nixlore.dev>
In-Reply-To: <338993@nixpkgs.nixlore.dev>
References: <338993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338993/commits/047dd2576c99b836a550a43f25f9e2d127c802e3
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/package.nix | 8 --------
 pkgs/by-name/au/audiobookshelf/wrapper.nix | 1 +
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 91008472059b..efa34166f093 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -56,14 +56,6 @@ buildNpmPackage {
   inherit pname src;
   inherit (source) version;
 
-  postPatch = ''
-    # Always skip version checks of the binary manager.
-    # We provide our own binaries, and don't want to trigger downloads.
-    substituteInPlace server/managers/BinaryManager.js --replace-fail \
-      'if (!this.validVersions.length) return true' \
-      'return true'
-  '';
-
   buildInputs = [ util-linux ];
   nativeBuildInputs = [ python3 ];
 
diff --git a/pkgs/by-name/au/audiobookshelf/wrapper.nix b/pkgs/by-name/au/audiobookshelf/wrapper.nix
index d8f16829ffb5..87d3358a425c 100644
--- a/pkgs/by-name/au/audiobookshelf/wrapper.nix
+++ b/pkgs/by-name/au/audiobookshelf/wrapper.nix
@@ -52,6 +52,7 @@
 
     NODE_ENV=production \
       SOURCE=nixpkgs \
+      SKIP_BINARIES_CHECK=1 \
       FFMPEG_PATH=${ffmpeg-full}/bin/ffmpeg \
       FFPROBE_PATH=${ffmpeg-full}/bin/ffprobe \
       CONFIG_PATH="$config" \
