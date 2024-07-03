From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] handbrake: nv-codec-headers -> nv-codec-headers-9
Date: Wed, 03 Jul 2024 21:29:11 +0000
Message-ID: <324418.patch.2dcc839f4499@nixpkgs.nixlore.dev>
In-Reply-To: <324418@nixpkgs.nixlore.dev>
References: <324418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324418/commits/2dcc839f449987369e9d808db0a7ed0bc48a4ec2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/handbrake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
index 0dc3ebc0fe38..b7e9b4229e7d 100644
--- a/pkgs/applications/video/handbrake/default.nix
+++ b/pkgs/applications/video/handbrake/default.nix
@@ -27,7 +27,7 @@
 , writeText
   # Processing, video codecs, containers
 , ffmpeg_7-full
-, nv-codec-headers
+, nv-codec-headers-9
 , libogg
 , x264
 , x265
@@ -270,7 +270,7 @@ let
        ]))
     # NOTE: 2018-12-27: Handbrake supports nv-codec-headers for Linux only,
     # look at ./make/configure.py search "enable_nvenc"
-    ++ optional stdenv.isLinux nv-codec-headers;
+    ++ optionals stdenv.isLinux [ nv-codec-headers-9 ];
 
     configureFlags = [
       "--disable-df-fetch"
