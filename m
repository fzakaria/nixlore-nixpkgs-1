From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] h2o: add passthru tests
Date: Wed, 19 Feb 2025 09:04:32 +0000
Message-ID: <383282.patch.d06f732760bc@nixpkgs.nixlore.dev>
In-Reply-To: <383282@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282/commits/d06f732760bc949830e2273ddc46e0c3eeb5683a
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 66f1e5712bef..5afdcbeab9aa 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -16,6 +16,7 @@
   withMruby ? true,
   bison,
   ruby,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -71,6 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  passthru = {
+    tests = { inherit (nixosTests) h2o; };
+  };
+
   meta = with lib; {
     description = "Optimized HTTP/1.x, HTTP/2, HTTP/3 server";
     homepage = "https://h2o.examp1e.net";
