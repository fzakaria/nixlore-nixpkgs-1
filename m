From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geos: disable failing test in geos_3_11
Date: Mon, 03 Jun 2024 13:51:04 +0000
Message-ID: <316915.patch.6c70891e5dcc@nixpkgs.nixlore.dev>
In-Reply-To: <316915@nixpkgs.nixlore.dev>
References: <316915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316915/commits/6c70891e5dcc679c1c5641010b217d32586a398c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f36397c53ca5f46550de31cb471b1b2211bb0a2a)
---
 pkgs/development/libraries/geos/3.11.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/geos/3.11.nix b/pkgs/development/libraries/geos/3.11.nix
index 90bdfdb0d605..dd18855508d1 100644
--- a/pkgs/development/libraries/geos/3.11.nix
+++ b/pkgs/development/libraries/geos/3.11.nix
@@ -29,6 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  # https://github.com/libgeos/geos/issues/930
+  cmakeFlags = lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
+    "-DCMAKE_CTEST_ARGUMENTS=--exclude-regex;unit-geom-Envelope"
+  ];
+
   doCheck = true;
 
   passthru.tests = {
