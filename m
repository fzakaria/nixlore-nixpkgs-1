From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tigervnc: add h264 support
Date: Wed, 14 May 2025 15:05:43 +0000
Message-ID: <407050.patch.0829361f08b2@nixpkgs.nixlore.dev>
In-Reply-To: <407050@nixpkgs.nixlore.dev>
References: <407050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407050/commits/0829361f08b2568ce8e2fa1de0166ddf6c1491d1
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work for me, but this does add the option
---
 pkgs/by-name/ti/tigervnc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index 617d901ed547..92853c15b8ed 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -22,6 +22,7 @@
   perl,
   makeWrapper,
   nixosTests,
+  ffmpeg,
 }:
 
 stdenv.mkDerivation rec {
@@ -138,6 +139,7 @@ stdenv.mkDerivation rec {
       libjpeg_turbo
       pixman
       gawk
+      ffmpeg
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux (
       with xorg;
