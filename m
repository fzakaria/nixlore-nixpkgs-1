From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez-alsa: 4.1.1 -> 4.3.1
Date: Wed, 16 Apr 2025 05:47:39 +0000
Message-ID: <399075.patch.de9e13b3e5d0@nixpkgs.nixlore.dev>
In-Reply-To: <399075@nixpkgs.nixlore.dev>
References: <399075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399075/commits/de9e13b3e5d00eb061880b42269402d4df125d24
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Arkq/bluez-alsa/compare/v4.1.1...v4.3.1
---
 pkgs/by-name/bl/bluez-alsa/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/bluez-alsa/package.nix b/pkgs/by-name/bl/bluez-alsa/package.nix
index 8b144b85c781..24fbbc765b66 100644
--- a/pkgs/by-name/bl/bluez-alsa/package.nix
+++ b/pkgs/by-name/bl/bluez-alsa/package.nix
@@ -15,22 +15,28 @@
   pkg-config,
   readline,
   sbc,
+  python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bluez-alsa";
-  version = "4.1.1";
+  version = "4.3.1";
 
   src = fetchFromGitHub {
     owner = "Arkq";
     repo = "bluez-alsa";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-oGaYiSkOhqfjUl+mHTs3gqFcxli3cgkRtT6tbjy3ht0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Vebxyku7xl/ReU025iThEbvfHsi4kCbvFqlBGDWrHxc=";
   };
 
+  postPatch = ''
+    patchShebangs src/dbus-codegen.py
+  '';
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    python3
   ];
 
   buildInputs =
