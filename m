From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] zotero-beta: 7.0.0-111 -> 8.0-10
Date: Wed, 21 May 2025 16:14:43 +0000
Message-ID: <409474.patch.e911003d341c@nixpkgs.nixlore.dev>
In-Reply-To: <409474@nixpkgs.nixlore.dev>
References: <409474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409474/commits/e911003d341c7374218d5a8a4c029badeb824813
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero-beta/package.nix | 29 ++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
index 36f0efc4df75..cb739c53a630 100644
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ b/pkgs/by-name/zo/zotero-beta/package.nix
@@ -8,10 +8,13 @@
   atk,
   cairo,
   dbus-glib,
+  firefox-esr,
   gdk-pixbuf,
   glib,
   gtk3,
   libGL,
+  nspr,
+  nss,
   xorg,
   libgbm,
   pango,
@@ -20,15 +23,15 @@
 
 stdenv.mkDerivation rec {
   pname = "zotero";
-  version = "7.0.0-beta.111+b4f6c050e";
+  version = "8.0-beta.10+5a96e7c90";
 
   src =
     let
       escapedVersion = lib.escapeURL version;
     in
     fetchurl {
-      url = "https://download.zotero.org/client/beta/${escapedVersion}/Zotero-${escapedVersion}_linux-x86_64.tar.bz2";
-      hash = "sha256-pZsmS4gKCT8UAjz9IJg5C7n4kk7bWT/7H5ONF20CzPM=";
+      url = "https://download.zotero.org/client/beta/${escapedVersion}/Zotero-${escapedVersion}_linux-x86_64.tar.xz";
+      hash = "sha256-tlIvUyp0wGQyyF1pvTqHaM019iV26mZlaqsgsRSzYMs=";
     };
 
   dontPatchELF = true;
@@ -82,11 +85,25 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
+    pkg_dir="$prefix/usr/lib/zotero-bin-${version}"
+
     # Copy package contents to the output directory
-    mkdir -p "$prefix/usr/lib/zotero-bin-${version}"
-    cp -r * "$prefix/usr/lib/zotero-bin-${version}"
+    mkdir -p "$pkg_dir"
+    cp -r * "$pkg_dir"
+
+    ln -sf ${nss}/lib/libfreeblpriv3.so "$pkg_dir/libfreeblpriv3.so"
+    ln -sf ${firefox-esr}/lib/firefox/libgkcodecs.so "$pkg_dir/libgkcodecs.so"
+    ln -sf ${firefox-esr}/lib/firefox/libmozsqlite3.so "$pkg_dir/libmozsqlite3.so"
+    ln -sf ${nspr}/lib/libnspr4.so "$pkg_dir/libnspr4.so"
+    ln -sf ${nss}/lib/libnss3.so "$pkg_dir/libnss3.so"
+    ln -sf ${nss}/lib/libnssckbi.so "$pkg_dir/libnssckbi.so"
+    ln -sf ${nss}/lib/libnssutil3.so "$pkg_dir/libnssutil3.so"
+    ln -sf ${nss}/lib/libsoftokn3.so "$pkg_dir/libsoftokn3.so"
+    ln -sf ${nss}/lib/libssl3.so "$pkg_dir/libssl3.so"
+    ln -sf ${firefox-esr}/lib/firefox/libxul.so "$pkg_dir/libxul.so"
+
     mkdir -p "$out/bin"
-    ln -s "$prefix/usr/lib/zotero-bin-${version}/zotero" "$out/bin/"
+    ln -s "$pkg_dir/zotero" "$out/bin/"
 
     # Install desktop file and icons
     mkdir -p $out/share/applications
