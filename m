From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maplibre-gl-native: fix build with gcc 13
Date: Sun, 28 Jan 2024 16:55:56 +0000
Message-ID: <284574.patch.273af5cdaac5@nixpkgs.nixlore.dev>
In-Reply-To: <284574@nixpkgs.nixlore.dev>
References: <284574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284574/commits/273af5cdaac56b32c90ec6e435b4bd6f32150bbb
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/maplibre-gl-native/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/maplibre-gl-native/default.nix b/pkgs/development/libraries/maplibre-gl-native/default.nix
index 65a5c266ee6a..722f51dc9a44 100644
--- a/pkgs/development/libraries/maplibre-gl-native/default.nix
+++ b/pkgs/development/libraries/maplibre-gl-native/default.nix
@@ -60,6 +60,7 @@ mkDerivation rec {
     # Needed with GCC 12 but problematic with some old GCCs
     "-Wno-error=use-after-free"
   ]);
+  env.CXXFLAGS = "-include cstdint";
 
   meta = with lib; {
     description = "Open-source alternative to Mapbox GL Native";
