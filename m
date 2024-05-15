From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayland: fix build
Date: Wed, 15 May 2024 02:29:56 +0000
Message-ID: <311819.patch.2f7878185b1e@nixpkgs.nixlore.dev>
In-Reply-To: <311819@nixpkgs.nixlore.dev>
References: <311819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311819/commits/2f7878185b1e4b8518311806f4700a1da9fb4b74
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/libraries/wayland/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
index 8bc53de162f7..448a43c2f580 100644
--- a/pkgs/development/libraries/wayland/default.nix
+++ b/pkgs/development/libraries/wayland/default.nix
@@ -21,6 +21,8 @@
 , docbook_xml_dtd_45
 , docbook_xml_dtd_42
 , testers
+, makeFontsConf
+, dejavu_fonts
 }:
 
 # Documentation is only built when building libraries.
@@ -53,6 +55,10 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i '/os-wrappers-test/d' tests/meson.build
   '';
 
+  FONTCONFIG_FILE = lib.optionalString withDocumentation (makeFontsConf {
+    fontDirectories = [ dejavu_fonts ];
+  });
+
   outputs = [ "out" "bin" "dev" ] ++ lib.optionals withDocumentation [ "doc" "man" ];
   separateDebugInfo = true;
 
