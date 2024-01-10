From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: Disable x86_64 only features on aarch64
Date: Wed, 10 Jan 2024 19:47:53 +0000
Message-ID: <280102.patch.58d2729d1abb@nixpkgs.nixlore.dev>
In-Reply-To: <280102@nixpkgs.nixlore.dev>
References: <280102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280102/commits/58d2729d1abb7c14e19245f780bf48583367dfb0
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the aarch64-linux build: https://hydra.nixos.org/build/245937700/nixlog/2/tail
QSV is the Intel Quick Sync Video hardware encoder.
---
 pkgs/applications/video/obs-studio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index d64f52d90d4d..02875950acb4 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -139,6 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_BROWSER=ON"
     "-DCEF_ROOT_DIR=../../cef"
     "-DENABLE_JACK=ON"
+    (lib.cmakeBool "ENABLE_QSV11" stdenv.hostPlatform.isx86_64)
   ];
 
   dontWrapGApps = true;
