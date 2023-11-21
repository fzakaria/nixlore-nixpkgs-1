From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/34] gtranslator: Fix build with libxml2 2.12
Date: Tue, 21 Nov 2023 21:30:43 +0000
Message-ID: <269060.patch.48aa4ec63d53@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/48aa4ec63d532b5f5f29c7fd440a9f125f487755
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gtranslator/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/text/gtranslator/default.nix b/pkgs/tools/text/gtranslator/default.nix
index 5c9c7c868738..b795feb571fa 100644
--- a/pkgs/tools/text/gtranslator/default.nix
+++ b/pkgs/tools/text/gtranslator/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchurl
+, fetchpatch
 , meson
 , ninja
 , pkg-config
@@ -29,6 +30,14 @@ stdenv.mkDerivation rec {
     sha256 = "MBAgTfXHpa4Cf1owsVRNaXfUF/Dku53il/CtGoAzGHM=";
   };
 
+  patches = [
+    # Fix build with libxml2 2.12
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gtranslator/-/commit/db991f4c897f8a13bfb2db6f1b8bc60f39a98e4d.patch";
+      hash = "sha256-AFhxMXoJM/x6U92HzPP721vNIUQZPRQ0eEReZREmKiQ=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
