From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] soxr: fix include directory in pkgconfig file
Date: Thu, 24 Apr 2025 19:02:05 +0000
Message-ID: <401526.patch.a53c45809b01@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/a53c45809b017f7828731e9453f380dcb0918e08
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The include directory in soxr.pc points to the wrong output. Fix it.

(Upstream seems dead -- the last upstream commit is from 2018 and the
few merge requests that have been made since then are neither merged nor
closed.)

Fixes: a7853ab93a06d5fe ("soxr: extract dev output")
---
 pkgs/by-name/so/soxr/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/so/soxr/package.nix b/pkgs/by-name/so/soxr/package.nix
index 61121b019e5f..156650a09ef1 100644
--- a/pkgs/by-name/so/soxr/package.nix
+++ b/pkgs/by-name/so/soxr/package.nix
@@ -27,6 +27,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    # Workaround for upstream not using GNUInstallDirs.
+    "-DINCLUDE_INSTALL_DIR=${placeholder "dev"}/include"
+  ];
+
   meta = with lib; {
     description = "Audio resampling library";
     homepage = "https://soxr.sourceforge.net";
