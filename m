From: "Steven Keuchel" <steven.keuchel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjxl: fix broken extglob in patchPhase
Date: Thu, 28 Nov 2024 20:35:35 +0000
Message-ID: <359952.patch.6ac0fc47fe62@nixpkgs.nixlore.dev>
In-Reply-To: <359952@nixpkgs.nixlore.dev>
References: <359952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359952/commits/6ac0fc47fe62907104534b6f0cc5e30720835110
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libjxl/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libjxl/package.nix b/pkgs/by-name/li/libjxl/package.nix
index 57f4ab170faf..6211023c59d8 100644
--- a/pkgs/by-name/li/libjxl/package.nix
+++ b/pkgs/by-name/li/libjxl/package.nix
@@ -126,10 +126,9 @@ stdenv.mkDerivation rec {
   postPatch = ''
     # Make sure we do not accidentally build against some of the vendored dependencies
     # If it asks you to "run deps.sh to fetch the build dependencies", then you are probably missing a JPEGXL_FORCE_SYSTEM_* flag
-    (
-      shopt -s extglob
-      rm -rf third_party/!(sjpeg)/
-    )
+    shopt -s extglob
+    rm -rf third_party/!(sjpeg)/
+    shopt -u extglob
 
     substituteInPlace plugins/gdk-pixbuf/jxl.thumbnailer \
       --replace '/usr/bin/gdk-pixbuf-thumbnailer' "$out/libexec/gdk-pixbuf-thumbnailer-jxl"
