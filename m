From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xdg-desktop-portal: format
Date: Wed, 01 Jan 2025 06:05:15 +0000
Message-ID: <369870.patch.fbdfa0549ae9@nixpkgs.nixlore.dev>
In-Reply-To: <369870@nixpkgs.nixlore.dev>
References: <369870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369870/commits/fbdfa0549ae94f70d2cc266861979e6d018fc311
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/xdg-desktop-portal/default.nix         | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
index b492fba90534..52a78442e84c 100644
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -74,12 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./installed-tests-share.patch
   ];
 
-  # until/unless bubblewrap ships a pkg-config file, meson has no way to find it when cross-compiling.
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace-fail "find_program('bwrap'"  "find_program('${lib.getExe bubblewrap}'"
-  '';
-
   nativeBuildInputs = [
     docbook_xml_dtd_412
     docbook_xml_dtd_43
@@ -149,6 +143,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  postPatch = ''
+    # until/unless bubblewrap ships a pkg-config file, meson has no way to find it when cross-compiling.
+    substituteInPlace meson.build \
+      --replace-fail "find_program('bwrap'"  "find_program('${lib.getExe bubblewrap}'"
+  '';
+
   preCheck = ''
     # For test_trash_file
     export HOME=$(mktemp -d)
