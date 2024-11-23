From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencomposite: add meta.platforms
Date: Sat, 23 Nov 2024 08:19:04 +0000
Message-ID: <358343.patch.c0722d0f4ef9@nixpkgs.nixlore.dev>
In-Reply-To: <358343@nixpkgs.nixlore.dev>
References: <358343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358343/commits/c0722d0f4ef98e6ca62c586e684228e22d350d91
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenComposite can't work on macOS as openxr-loader doesn't work on
darwin.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 704efbd9aa3494cf4f762737274c13e9e90ca393)
---
 pkgs/by-name/op/opencomposite/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/opencomposite/package.nix b/pkgs/by-name/op/opencomposite/package.nix
index 30a18084aa32..dec0433ff336 100644
--- a/pkgs/by-name/op/opencomposite/package.nix
+++ b/pkgs/by-name/op/opencomposite/package.nix
@@ -11,6 +11,7 @@
   vulkan-headers,
   vulkan-loader,
   xorg,
+  openxr-loader,
 }:
 
 stdenv.mkDerivation {
@@ -61,5 +62,7 @@ stdenv.mkDerivation {
     homepage = "https://gitlab.com/znixian/OpenOVR";
     license = with lib.licenses; [ gpl3Only ];
     maintainers = with lib.maintainers; [ Scrumplex ];
+    # This can realistically only work on systems that support OpenXR Loader
+    inherit (openxr-loader.meta) platforms;
   };
 }
