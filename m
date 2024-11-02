From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ffmpeg: fix build for 7.0.2
Date: Sat, 02 Nov 2024 19:05:42 +0000
Message-ID: <353200.patch.4d051035299f@nixpkgs.nixlore.dev>
In-Reply-To: <353200@nixpkgs.nixlore.dev>
References: <353200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353200/commits/4d051035299f6fc5af5a5a6b7617ce072c3e8b05
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 3ee371bf0958..17b9020ecf02 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -462,6 +462,13 @@ stdenv.mkDerivation (
           hash = "sha256-sqUUSOPTPLwu2h8GbAw4SfEf+0oWioz52BcpW1n4v3Y=";
         })
       ]
+      ++ optionals (lib.versionAtLeast version "7.0" && lib.versionOlder version "7.1") [
+        (fetchpatch2 {
+          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/3e6c7948626f19c46c1a630c788ea6bbd9e7fbcb";
+          hash = "sha256-HmijTDNqKaNpIMe3re4rIMKEo2udd7VFZdryV/+xiYM=";
+          excludes = [ "libavcodec/version.h" ];
+        })
+      ]
       ++ optionals (lib.versionAtLeast version "7.1") [
         ./0001-avfoundation.m-macOS-SDK-10.12-compatibility.patch
         ./fix-fate-ffmpeg-spec-disposition-7.1.patch
