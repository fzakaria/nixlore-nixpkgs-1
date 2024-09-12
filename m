From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] louvre: 2.2.0-1 -> 2.9.0-1
Date: Thu, 12 Sep 2024 04:35:47 +0000
Message-ID: <341292.patch.6a65627a05be@nixpkgs.nixlore.dev>
In-Reply-To: <341292@nixpkgs.nixlore.dev>
References: <341292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341292/commits/6a65627a05be25ff0091b38d845b32f92a4b83d6
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/louvre/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/lo/louvre/package.nix b/pkgs/by-name/lo/louvre/package.nix
index 668e1e2d1a25..28e0c17d2d23 100644
--- a/pkgs/by-name/lo/louvre/package.nix
+++ b/pkgs/by-name/lo/louvre/package.nix
@@ -22,16 +22,22 @@
 }:
 stdenv.mkDerivation (self: {
   pname = "louvre";
-  version = "2.2.0-1";
-  rev = "v${self.version}";
-  hash = "sha256-Ds1TTxHFq0Z88djdpAunhtKAipOCTodKIKOh5oxF568=";
+  version = "2.9.0-1";
 
   src = fetchFromGitHub {
-    inherit (self) rev hash;
     owner = "CuarzoSoftware";
     repo = "Louvre";
+    rev = "v${self.version}";
+    hash = "sha256-0M1Hl5kF8r4iFflkGBb9CWqwzauSZPVKSRNWZKFZC4U=";
   };
 
+  sourceRoot = "${self.src.name}/src";
+
+  postPatch = ''
+    substituteInPlace examples/meson.build \
+      --replace-fail "/usr/local/share/wayland-sessions" "${placeholder "out"}/share/wayland-sessions"
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
@@ -58,11 +64,6 @@ stdenv.mkDerivation (self: {
 
   outputs = [ "out" "dev" ];
 
-  preConfigure = ''
-    # The root meson.build file is in src/
-    cd src
-  '';
-
   meta = {
     description = "C++ library for building Wayland compositors";
     homepage = "https://github.com/CuarzoSoftware/Louvre";
