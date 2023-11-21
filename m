From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/34] grilo-plugins: Fix build with libxml2 2.12
Date: Tue, 21 Nov 2023 21:30:42 +0000
Message-ID: <269060.patch.f91bc8cee2d9@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/f91bc8cee2d92552e30f3fd5a30fda26eeb00b89
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/grilo-plugins/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/grilo-plugins/default.nix b/pkgs/development/libraries/grilo-plugins/default.nix
index 88b83a32918f..9380cb665782 100644
--- a/pkgs/development/libraries/grilo-plugins/default.nix
+++ b/pkgs/development/libraries/grilo-plugins/default.nix
@@ -1,5 +1,7 @@
-{ lib, stdenv
+{ stdenv
+, lib
 , fetchurl
+, fetchpatch
 , substituteAll
 , meson
 , ninja
@@ -51,6 +53,13 @@ stdenv.mkDerivation rec {
         gst-plugins-bad
       ]);
     })
+
+    # Fix build with libxml2 2.12
+    # https://gitlab.gnome.org/GNOME/grilo-plugins/-/merge_requests/140
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/grilo-plugins/-/commit/b07f872defd826ebcf10931a138f8d7ef7d6657e.patch";
+      hash = "sha256-t9T3AyCe9TKHdRhgzNRp5djGQYvPOMwEP39JcW8FPAA=";
+    })
   ];
 
   nativeBuildInputs = [
