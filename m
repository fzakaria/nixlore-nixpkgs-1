From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-bad: fix aarch64-darwin build
Date: Fri, 11 Apr 2025 20:51:00 +0000
Message-ID: <398009.patch.15e62cb1c8a7@nixpkgs.nixlore.dev>
In-Reply-To: <398009@nixpkgs.nixlore.dev>
References: <398009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398009/commits/15e62cb1c8a7d09545f4ff2e7c3baceb9e5ed4b9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package requires a newer SDK to access
`kVTCompressionPropertyKey_ConstantBitRate`.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/development/libraries/gstreamer/bad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 8e68ff48fe37..b7d246e64088 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -113,6 +113,7 @@
   hotdoc,
   guiSupport ? true,
   gst-plugins-bad,
+  apple-sdk_13,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -284,6 +285,7 @@ stdenv.mkDerivation (finalAttrs: {
       CoreVideo
       Foundation
       MediaToolbox
+      apple-sdk_13
     ];
 
   mesonFlags =
