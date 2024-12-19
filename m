From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprsunset: fix and enable strictDeps
Date: Thu, 19 Dec 2024 19:11:53 +0000
Message-ID: <366614.patch.bdeadc8797a8@nixpkgs.nixlore.dev>
In-Reply-To: <366614@nixpkgs.nixlore.dev>
References: <366614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366614/commits/bdeadc8797a867f8bf3b36dbfc168a81c697232c
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprsunset/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/hy/hyprsunset/package.nix b/pkgs/by-name/hy/hyprsunset/package.nix
index 83931b1e337e..2202d52b8445 100644
--- a/pkgs/by-name/hy/hyprsunset/package.nix
+++ b/pkgs/by-name/hy/hyprsunset/package.nix
@@ -23,6 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SVkcePzX9PAlWsPSGBaxiNFCouiQmGOezhMo0+zhDIQ=";
   };
 
+  postPatch = ''
+    # hyprwayland-scanner is not required at runtime
+    substituteInPlace CMakeLists.txt --replace-fail "hyprwayland-scanner>=0.4.0" ""
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -37,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-scanner
   ];
 
+  strictDeps = true;
+
   passthru = {
     updateScript = nix-update-script { };
   };
