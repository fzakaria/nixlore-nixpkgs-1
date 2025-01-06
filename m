From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] also-ucm-conf: replace hardcoded paths to `/bin/rm` and `/bin/mkdir`
Date: Mon, 06 Jan 2025 17:17:33 +0000
Message-ID: <371501.patch.c7f8fe583f8f@nixpkgs.nixlore.dev>
In-Reply-To: <371501@nixpkgs.nixlore.dev>
References: <371501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371501/commits/c7f8fe583f8f24092ef052ffeaf7c923dfd639d1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-ucm-conf/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/al/alsa-ucm-conf/package.nix b/pkgs/by-name/al/alsa-ucm-conf/package.nix
index 462f9d3eea16..6cefe06a8e4d 100644
--- a/pkgs/by-name/al/alsa-ucm-conf/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf/package.nix
@@ -3,6 +3,8 @@
   fetchurl,
   lib,
   stdenv,
+  coreutils,
+  kmod,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,6 +21,23 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
+    substituteInPlace ucm2/lib/card-init.conf \
+      --replace-fail "/bin/rm" "${coreutils}/bin/rm" \
+      --replace-fail "/bin/mkdir" "${coreutils}/bin/mkdir"
+
+    files=(
+        "ucm2/HDA/HDA.conf"
+        "ucm2/codecs/rt715/init.conf"
+        "ucm2/codecs/rt715-sdca/init.conf"
+        "ucm2/Intel/cht-bsw-rt5672/cht-bsw-rt5672.conf"
+        "ucm2/Intel/bytcr-rt5640/bytcr-rt5640.conf"
+    )
+
+    for file in "''${files[@]}"; do
+        substituteInPlace "$file" \
+            --replace-fail '/sbin/modprobe' '${kmod}/bin/modprobe'
+    done
+
     mkdir -p $out/share/alsa
     cp -r ucm ucm2 $out/share/alsa
 
