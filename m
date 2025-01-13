From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] protozero: modernize
Date: Mon, 13 Jan 2025 14:10:52 +0000
Message-ID: <373459.patch.2a4d344b9a68@nixpkgs.nixlore.dev>
In-Reply-To: <373459@nixpkgs.nixlore.dev>
References: <373459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373459/commits/2a4d344b9a682a19c7f559e327d7ce88c9f2ef77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protozero/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/protozero/package.nix b/pkgs/by-name/pr/protozero/package.nix
index 90fd57880252..780c12af4352 100644
--- a/pkgs/by-name/pr/protozero/package.nix
+++ b/pkgs/by-name/pr/protozero/package.nix
@@ -5,30 +5,30 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "protozero";
   version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "mapbox";
     repo = "protozero";
-    rev = "v${version}";
-    sha256 = "sha256-kqR0YLxkRu8WclxaoR/zx+2sRTEZus7dUTbqjBkv12U=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kqR0YLxkRu8WclxaoR/zx+2sRTEZus7dUTbqjBkv12U=";
   };
 
   nativeBuildInputs = [ cmake ];
 
-  meta = with lib; {
+  meta = {
     description = "Minimalistic protocol buffer decoder and encoder in C++";
     homepage = "https://github.com/mapbox/protozero";
-    license = with licenses; [
+    license = with lib.licenses; [
       bsd2
       asl20
     ];
     changelog = [
-      "https://github.com/mapbox/protozero/releases/tag/v${version}"
-      "https://github.com/mapbox/protozero/blob/v${version}/CHANGELOG.md"
+      "https://github.com/mapbox/protozero/releases/tag/v${finalAttrs.version}"
+      "https://github.com/mapbox/protozero/blob/v${finalAttrs.version}/CHANGELOG.md"
     ];
-    maintainers = with maintainers; teams.geospatial.members ++ [ das-g ];
+    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ das-g ]);
   };
-}
+})
