From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h2o: wrap executables with perl
Date: Wed, 12 Feb 2025 09:46:31 +0000
Message-ID: <381416.patch.2e5112ad438a@nixpkgs.nixlore.dev>
In-Reply-To: <381416@nixpkgs.nixlore.dev>
References: <381416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381416/commits/2e5112ad438ae58fcb7d3a729ebe30392413dd13
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index c1f29fc62e27..9fbe8b8ca21a 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   cmake,
+  makeWrapper,
   ninja,
   perl,
   brotli,
@@ -35,18 +36,27 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     cmake
+    makeWrapper
     ninja
-    perl
   ];
   buildInputs = [
     brotli
     openssl
     libcap
     libuv
+    perl
     zlib
     wslay
   ];
 
+  postInstall = ''
+    EXES="$(find "$out/share/h2o" -type f -executable)"
+    for exe in $EXES; do
+      wrapProgram "$exe" \
+        --set "H2O_PERL" "${lib.getExe perl}"
+    done
+  '';
+
   meta = with lib; {
     description = "Optimized HTTP/1.x, HTTP/2, HTTP/3 server";
     homepage = "https://h2o.examp1e.net";
