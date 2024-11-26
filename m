From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openh264: disable -Werror
Date: Tue, 26 Nov 2024 21:27:55 +0000
Message-ID: <359425.patch.012046422eda@nixpkgs.nixlore.dev>
In-Reply-To: <359425@nixpkgs.nixlore.dev>
References: <359425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359425/commits/012046422eda800b47abda1129ce8f10597bd3f8
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-Werror isn't suitable for distro builds because it means new
breakages can appear before upstream has a chance to do anything about
them, and they might not be worth failing the build over.

Fixes building for musl.

Link: https://github.com/cisco/openh264/pull/3809
---
 pkgs/by-name/op/openh264/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/openh264/package.nix b/pkgs/by-name/op/openh264/package.nix
index 18766f628c12..a8a74377e4ff 100644
--- a/pkgs/by-name/op/openh264/package.nix
+++ b/pkgs/by-name/op/openh264/package.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [ "out" "dev" ];
 
+  postPatch = ''
+    substituteInPlace meson.build --replace-fail "'-Werror'," ""
+  '';
+
   nativeBuildInputs = [
     meson
     nasm
