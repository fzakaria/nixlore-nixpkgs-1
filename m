From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libconfig: backport test fix for 32-bit systems
Date: Fri, 02 May 2025 05:33:23 +0000
Message-ID: <403543.patch.8c70e1a831da@nixpkgs.nixlore.dev>
In-Reply-To: <403543@nixpkgs.nixlore.dev>
References: <403543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403543/commits/8c70e1a831da8455b70260ac51bcc7e248fc04ae
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change testsuite fails on
`i686Linux.libconfig` as:

    files "temp.cfg" and "./testdata/binhex.cfg" differ starting at line 5, char 12
    tests.c:55: failed assert: ("temp.cfg") ["temp.cfg"] ==txtfile (output_file) ["./testdata/binhex.cfg"]
    [FAIL] BinaryAndHex
---
 pkgs/by-name/li/libconfig/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/li/libconfig/package.nix b/pkgs/by-name/li/libconfig/package.nix
index dcca5671a92a..97a81eb7456b 100644
--- a/pkgs/by-name/li/libconfig/package.nix
+++ b/pkgs/by-name/li/libconfig/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   # This also disables building tests.
   # on static windows cross-compile they fail to build
   doCheck ? with stdenv.hostPlatform; !(isWindows && isStatic),
@@ -16,6 +17,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-BR4V3Q6QfESQXzF5M/VIcxTypW6MZybIMEzpkIhIUKo=";
   };
 
+  patches = [
+    # Fix tests on i686-linux:
+    #   https://github.com/hyperrealm/libconfig/pull/260
+    # TODO: remove with a next release
+    (fetchpatch {
+      name = "32-bit-tests.patch";
+      url = "https://github.com/hyperrealm/libconfig/commit/b90c45a18110fcca415d00a98ff79c908c42544b.patch";
+      hash = "sha256-8CihXbpKx0Rn0CFxyP6+f6m8vUYehCl/1EtTo98VpfM=";
+    })
+  ];
+
   inherit doCheck;
 
   configureFlags =
