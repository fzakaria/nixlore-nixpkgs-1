From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/34] libgsf: Fix build with libxml2 2.12
Date: Tue, 21 Nov 2023 21:30:22 +0000
Message-ID: <269060.patch.87212c4eefd8@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/87212c4eefd8ef3c2d88cbdba4e00abdfa456b02
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgsf/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/libgsf/default.nix b/pkgs/development/libraries/libgsf/default.nix
index eec93fa11169..ca2a82fc4b8a 100644
--- a/pkgs/development/libraries/libgsf/default.nix
+++ b/pkgs/development/libraries/libgsf/default.nix
@@ -1,4 +1,5 @@
 { fetchFromGitLab
+, fetchpatch
 , lib
 , stdenv
 , autoreconfHook
@@ -31,6 +32,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-iJcfR+iy1bbRkh+yCAEhY5ks8V6vXIPH7namZSvP98c=";
   };
 
+  patches = [
+    # Fix build with libxml 2.12
+    # https://gitlab.gnome.org/GNOME/libgsf/-/merge_requests/14
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/libgsf/-/commit/b6719aa4a8a0fc3acfd8e7ab339b3493f7251b22.patch";
+      hash = "sha256-tO+Fmwi8Iy0pz2fTlm1BlNVeu5hklu343ZfL3DpLYLA=";
+    })
+  ];
+
   postPatch = ''
     # Fix cross-compilation
     substituteInPlace configure.ac \
