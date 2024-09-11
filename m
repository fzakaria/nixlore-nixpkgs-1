From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] zeromq: add passthru.tests
Date: Wed, 11 Sep 2024 07:40:17 +0000
Message-ID: <341158.patch.a0eb45841d2b@nixpkgs.nixlore.dev>
In-Reply-To: <341158@nixpkgs.nixlore.dev>
References: <341158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341158/commits/a0eb45841d2b9fb312968a5a8f31be3c7e43c55e
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zeromq/4.x.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/libraries/zeromq/4.x.nix b/pkgs/development/libraries/zeromq/4.x.nix
index 3c3933e400c5..c5738c77a08a 100644
--- a/pkgs/development/libraries/zeromq/4.x.nix
+++ b/pkgs/development/libraries/zeromq/4.x.nix
@@ -8,6 +8,13 @@
   asciidoc,
   xmlto,
   enableDrafts ? false,
+  # for passthru.tests
+  azmq,
+  cppzmq,
+  czmq,
+  zmqpp,
+  ffmpeg,
+  python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -65,6 +72,17 @@ stdenv.mkDerivation (finalAttrs: {
     install -vDm644 -t "$out/share/man/man7" ../doc/*.7
   '';
 
+  passthru.tests = {
+    inherit
+      azmq
+      cppzmq
+      czmq
+      zmqpp
+      ;
+    pyzmq = python3.pkgs.pyzmq;
+    ffmpeg = ffmpeg.override { withZmq = true; };
+  };
+
   meta = {
     branch = "4";
     homepage = "http://www.zeromq.org";
