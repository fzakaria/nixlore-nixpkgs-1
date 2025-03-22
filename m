From: "Victor Rodriguez" <awtGerry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: ytui-music replace youtube-dl with yt-dlp
Date: Sat, 22 Mar 2025 20:43:30 +0000
Message-ID: <392195.patch.bd731ed62b52@nixpkgs.nixlore.dev>
In-Reply-To: <392195@nixpkgs.nixlore.dev>
References: <392195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392195/commits/bd731ed62b5263ad7aaa001d888f9c17cc02b4c8
X-GitHub-Login: awtGerry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

ytui-music was failing to build because it depends on youtube-dl which
is marked as insecure.
This PR replaces youtube-dl with yt-dlp, which is an actively maintained
fork.
---
 pkgs/by-name/yt/ytui-music/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/ytui-music/package.nix b/pkgs/by-name/yt/ytui-music/package.nix
index 8bc1d7e5334f..53ca6814919d 100644
--- a/pkgs/by-name/yt/ytui-music/package.nix
+++ b/pkgs/by-name/yt/ytui-music/package.nix
@@ -8,7 +8,7 @@
   stdenv,
   darwin,
   mpv,
-  youtube-dl,
+  yt-dlp,
   makeBinaryWrapper,
 }:
 
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     wrapProgram $out/bin/ytui_music \
-      --prefix PATH : ${lib.makeBinPath [ youtube-dl ]}
+      --prefix PATH : ${lib.makeBinPath [ yt-dlp ]}
   '';
 
   doInstallCheck = true;
