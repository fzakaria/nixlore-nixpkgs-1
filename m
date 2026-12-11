From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] fish-fillets-ng: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:02:37 +0000
Message-ID: <600992.patch.333cbb830a31@nixpkgs.nixlore.dev>
In-Reply-To: <600992@nixpkgs.nixlore.dev>
References: <600992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600992/commits/333cbb830a316fdc143efd30b5214c1dec482dc2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish-fillets-ng/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fi/fish-fillets-ng/package.nix b/pkgs/by-name/fi/fish-fillets-ng/package.nix
index 6b7866f15720..c5b20bf7da0a 100644
--- a/pkgs/by-name/fi/fish-fillets-ng/package.nix
+++ b/pkgs/by-name/fi/fish-fillets-ng/package.nix
@@ -11,6 +11,7 @@
   SDL_image,
   SDL_ttf,
   imagemagick,
+  libx11,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,6 +27,9 @@ stdenv.mkDerivation rec {
     sha256 = "169p0yqh2gxvhdilvjc2ld8aap7lv2nhkhkg4i1hlmgc6pxpkjgh";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     copyDesktopItems
@@ -38,6 +42,7 @@ stdenv.mkDerivation rec {
     SDL_mixer
     SDL_image
     SDL_ttf
+    libx11 # UTF-8 window title
   ];
 
   # pass in correct sdl-config for cross builds
