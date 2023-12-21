From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aacgain: use submodules, fix build
Date: Thu, 21 Dec 2023 15:15:08 +0000
Message-ID: <275840.patch.9b5c8b25f766@nixpkgs.nixlore.dev>
In-Reply-To: <275840@nixpkgs.nixlore.dev>
References: <275840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275840/commits/9b5c8b25f76648cb61b7562f5de4a1b72aef53b0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9b32adaed148560455bb805528e95c51f6f31b2)
---
 pkgs/applications/audio/aacgain/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
index 4d45de86f3a1..a89bb224a710 100644
--- a/pkgs/applications/audio/aacgain/default.nix
+++ b/pkgs/applications/audio/aacgain/default.nix
@@ -5,8 +5,6 @@
 , autoconf
 , automake
 , libtool
-, faad2
-, mp4v2
 }:
 
 stdenv.mkDerivation rec {
@@ -17,15 +15,10 @@ stdenv.mkDerivation rec {
     owner = "dgilman";
     repo = pname;
     rev = version;
-    sha256 = "sha256-9Y23Zh7q3oB4ha17Fpm1Hu2+wtQOA1llj6WDUAO2ARU=";
+    hash = "sha256-842+ueBSrTRs/e14d2LUd+uFi2qgJOYv+dswpC0lgIo=";
+    fetchSubmodules = true;
   };
 
-  postPatch = ''
-    cp -R ${faad2.src}/* 3rdparty/faad2
-    cp -R ${mp4v2.src}/* 3rdparty/mp4v2
-    chmod -R +w 3rdparty
-  '';
-
   nativeBuildInputs = [
     cmake
     autoconf
