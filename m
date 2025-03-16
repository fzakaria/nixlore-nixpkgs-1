From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wvkbd: fix cross compilation
Date: Sun, 16 Mar 2025 22:01:10 +0000
Message-ID: <390508.patch.2bfd01e4440c@nixpkgs.nixlore.dev>
In-Reply-To: <390508@nixpkgs.nixlore.dev>
References: <390508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390508/commits/2bfd01e4440cd80d031ccf236412101b20f14011
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wv/wvkbd/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wv/wvkbd/package.nix b/pkgs/by-name/wv/wvkbd/package.nix
index f646cbf08bb0..debeceb021ad 100644
--- a/pkgs/by-name/wv/wvkbd/package.nix
+++ b/pkgs/by-name/wv/wvkbd/package.nix
@@ -26,11 +26,12 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace Makefile \
-      --replace "pkg-config" "$PKG_CONFIG"
+      --replace-fail "pkg-config" "$PKG_CONFIG"
   '';
 
   nativeBuildInputs = [
     pkg-config
+    scdoc
     wayland-scanner
   ];
   buildInputs = [
@@ -40,10 +41,11 @@ stdenv.mkDerivation rec {
     libxkbcommon
     pango
     wayland
-    scdoc
   ];
   installFlags = [ "PREFIX=$(out)" ];
 
+  strictDeps = true;
+
   meta = with lib; {
     homepage = "https://github.com/jjsullivan5196/wvkbd";
     description = "On-screen keyboard for wlroots";
