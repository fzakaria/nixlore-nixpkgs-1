From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/34] libxmlxx3: Fix build with latest libxml2
Date: Tue, 21 Nov 2023 21:30:15 +0000
Message-ID: <269060.patch.21e9f12fac90@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/21e9f12fac906627b6b0737150bc483b6929f676
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxmlxx/v3.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
index eba01b9ec92f..23e1d8d8cbed 100644
--- a/pkgs/development/libraries/libxmlxx/v3.nix
+++ b/pkgs/development/libraries/libxmlxx/v3.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchurl
+, fetchpatch
 , pkg-config
 , libxml2
 , glibmm
@@ -20,6 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ulP16spFt59OwbOyi8gTb84mhzzTjy44HZNVKJ5DJAU=";
   };
 
+  patches = [
+    # Fix compilation with libxml 2.12.
+    (fetchpatch {
+      url = "https://github.com/libxmlplusplus/libxmlplusplus/commit/6e7e90984418a983101f51352f91231be56efb32.patch";
+      hash = "sha256-jWB4TJ7nOu3pJYdgf6hPJdNG8tbIj8MB5xI9JveWbSU=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     meson
