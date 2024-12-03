From: "Caleb Norton" <n0603919@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skia: Add macos dependencies
Date: Tue, 03 Dec 2024 02:26:18 +0000
Message-ID: <361299.patch.584f96f40457@nixpkgs.nixlore.dev>
In-Reply-To: <361299@nixpkgs.nixlore.dev>
References: <361299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361299/commits/584f96f40457c375b639f986dd7ea3204dfb1ca0
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skia/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix
index 6622b305e5b7..887cd8ccdcfc 100644
--- a/pkgs/by-name/sk/skia/package.nix
+++ b/pkgs/by-name/sk/skia/package.nix
@@ -95,6 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
     "libwebp"
   ] ++ lib.optionals enableVulkan [
     "skia_use_vulkan=true"
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "skia_use_fontconfig=true"
+    "skia_use_freetype=true"
+    "skia_use_metal=true"
   ];
 
   env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-lz";
