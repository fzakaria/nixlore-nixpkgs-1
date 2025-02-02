From: "Mitchell Pleune" <mitchpleune@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glog: patch /usr/bin/true in tests
Date: Sun, 02 Feb 2025 18:47:18 +0000
Message-ID: <378903.patch.4f680c2bf76e@nixpkgs.nixlore.dev>
In-Reply-To: <378903@nixpkgs.nixlore.dev>
References: <378903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378903/commits/4f680c2bf76e59a75562d42c4f95c14b25667871
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests appear to use `/usr/bin/true` as a fake mailer, which causes an
error in the check phase. This does not cause the tests to fail, and
this is why the replace is a warn and not fail. Patching it nonetheless.
---
 pkgs/by-name/gl/glog/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glog/package.nix b/pkgs/by-name/gl/glog/package.nix
index ed30b55a60f4..e6b0ff6c7795 100644
--- a/pkgs/by-name/gl/glog/package.nix
+++ b/pkgs/by-name/gl/glog/package.nix
@@ -6,9 +6,10 @@
   gflags,
   gtest,
   perl,
+  pkgsBuildHost,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: rec {
   pname = "glog";
   version = "0.7.1";
 
@@ -19,6 +20,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-+nwWP6VBmhgU7GCPSEGUzvUSCc48wXME181WpJ5ABP4=";
   };
 
+  postPatch = lib.optionalString finalAttrs.doCheck ''
+    substituteInPlace src/logging_unittest.cc \
+      --replace-warn "/usr/bin/true" "${pkgsBuildHost.coreutils}/bin/true"
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [ gtest ];
@@ -90,4 +96,4 @@ stdenv.mkDerivation rec {
       r-burns
     ];
   };
-}
+})
