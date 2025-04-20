From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soxr: fix include directory in pkgconfig file
Date: Sun, 20 Apr 2025 22:44:40 +0000
Message-ID: <400409.patch.430040361803@nixpkgs.nixlore.dev>
In-Reply-To: <400409@nixpkgs.nixlore.dev>
References: <400409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400409/commits/430040361803fd0fc8c17499a8a99eaaf4b0a7b6
X-GitHub-Login: bjornfor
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
index 61121b019e5f..48ac6f480819 100644
--- a/pkgs/by-name/so/soxr/package.nix
+++ b/pkgs/by-name/so/soxr/package.nix
@@ -27,6 +27,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    # When upstream use GNUInstallDirs this can be removed.
+    "-DINCLUDE_INSTALL_DIR=${placeholder "dev"}/include"
+  ];
+
   meta = with lib; {
     description = "Audio resampling library";
     homepage = "https://soxr.sourceforge.net";
