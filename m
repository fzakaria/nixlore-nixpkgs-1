From: "Tomo" <68489118+Tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mpack: add passthru.tests.version
Date: Mon, 20 May 2024 23:33:50 +0000
Message-ID: <313259.patch.c2e1c242f469@nixpkgs.nixlore.dev>
In-Reply-To: <313259@nixpkgs.nixlore.dev>
References: <313259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313259/commits/c2e1c242f469f2d11c6a077ee2de4b1e26701905
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpack/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/mp/mpack/package.nix b/pkgs/by-name/mp/mpack/package.nix
index 1f1de3817ff7..d428fbe664c9 100644
--- a/pkgs/by-name/mp/mpack/package.nix
+++ b/pkgs/by-name/mp/mpack/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchurl,
+  testers,
+  mpack,
 }:
 
 stdenv.mkDerivation rec {
@@ -36,6 +38,16 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  passthru.tests = {
+    version = testers.testVersion {
+      command = ''
+        mpack 2>&1 || echo "mpack exited with error code $?"
+      '';
+      package = mpack;
+      version = "mpack version ${version}";
+    };
+  };
+
   meta = with lib; {
     description = "Utilities for encoding and decoding binary files in MIME";
     license = licenses.free;
