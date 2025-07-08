From: "Sin Ser'Hao" <shobu_serhao@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpaperd: added support for avif
Date: Tue, 08 Jul 2025 16:48:14 +0000
Message-ID: <423535.patch.e3f28c15645d@nixpkgs.nixlore.dev>
In-Reply-To: <423535@nixpkgs.nixlore.dev>
References: <423535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423535/commits/e3f28c15645dac84bc818774cfa0a287976e35c4
X-GitHub-Login: shobu13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added dav1d build requirement and avif cargo feature flag to enable support of .AVIF image files.

references:
https://github.com/danyspin97/wpaperd?tab=readme-ov-file#image-formats-support
https://github.com/image-rs/image/blob/main/README.md#supported-image-formats
---
 pkgs/by-name/wp/wpaperd/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wp/wpaperd/package.nix b/pkgs/by-name/wp/wpaperd/package.nix
index f2cf041a677b..4688e6101ab7 100644
--- a/pkgs/by-name/wp/wpaperd/package.nix
+++ b/pkgs/by-name/wp/wpaperd/package.nix
@@ -29,6 +29,11 @@ rustPlatform.buildRustPackage rec {
     wayland
     libGL
     libxkbcommon
+    dav1d
+  ];
+
+  buildFeatures = [
+    "avif"
   ];
 
   meta = with lib; {
