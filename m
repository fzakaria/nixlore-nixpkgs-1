From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice: skip tests for now
Date: Wed, 29 Nov 2023 12:06:37 +0000
Message-ID: <270925.patch.5f4ce4b64d6c@nixpkgs.nixlore.dev>
In-Reply-To: <270925@nixpkgs.nixlore.dev>
References: <270925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270925/commits/5f4ce4b64d6c072ad4cd0f47162531ff29cfe4c4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They expired in some way recently.
---
 pkgs/applications/office/libreoffice/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 44d07503b2fa..3f2885816a4b 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -393,7 +393,8 @@ in stdenv.mkDerivation (finalAttrs: {
 
   buildTargets = [ "build-nocheck" ];
 
-  doCheck = true;
+  # FIXME: https://github.com/NixOS/nixpkgs/pull/269828#issuecomment-1829260859
+  doCheck = variant == "fresh";
 
   # It installs only things to $out/lib/libreoffice
   postInstall = ''
