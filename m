From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "libreoffice: skip tests for now"
Date: Thu, 30 Nov 2023 19:48:36 +0000
Message-ID: <271264.patch.abfa927ff8fc@nixpkgs.nixlore.dev>
In-Reply-To: <271264@nixpkgs.nixlore.dev>
References: <271264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271264/commits/abfa927ff8fcd3cd113e3783085d11e4253ec115
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5f4ce4b64d6c072ad4cd0f47162531ff29cfe4c4.
It should all work now.
---
 pkgs/applications/office/libreoffice/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index a44d5bd8853a..e49f4be07b2f 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -400,8 +400,7 @@ in stdenv.mkDerivation (finalAttrs: {
 
   buildTargets = [ "build-nocheck" ];
 
-  # FIXME: https://github.com/NixOS/nixpkgs/pull/269828#issuecomment-1829260859
-  doCheck = variant == "fresh";
+  doCheck = true;
 
   # It installs only things to $out/lib/libreoffice
   postInstall = ''
