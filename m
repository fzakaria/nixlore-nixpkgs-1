From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ntopng: fix after noBrokenSymlinks
Date: Tue, 11 Feb 2025 16:13:30 +0000
Message-ID: <381214.patch.0bda26c625f5@nixpkgs.nixlore.dev>
In-Reply-To: <381214@nixpkgs.nixlore.dev>
References: <381214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381214/commits/0bda26c625f541bb0ec9ce920d43af6c13de6af5
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref. https://github.com/NixOS/nixpkgs/issues/380866
Ref. https://github.com/NixOS/nixpkgs/pull/370750
---
 pkgs/by-name/nt/ntopng/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/nt/ntopng/package.nix b/pkgs/by-name/nt/ntopng/package.nix
index 48ee6a6857b5..e26ff249810c 100644
--- a/pkgs/by-name/nt/ntopng/package.nix
+++ b/pkgs/by-name/nt/ntopng/package.nix
@@ -81,6 +81,16 @@ stdenv.mkDerivation (finalAttrs: {
         -i include/ntop_defines.h
   '';
 
+  # Upstream build system makes
+  # $out/share/ntopng/httpdocs/geoip/README.geolocation.md a dangling symlink
+  # to ../../doc/README.geolocation.md. Copying the whole doc/ tree adds over
+  # 70 MiB to the output size, so only copy the files we need for now.
+  # (Ref. noBrokenSymlinks.)
+  postInstall = ''
+    mkdir -p "$out/share/ntopng/doc"
+    cp -r doc/README.geolocation.md "$out/share/ntopng/doc/"
+  '';
+
   enableParallelBuilding = true;
 
   meta = with lib; {
