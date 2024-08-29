From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blockbook: 0.3.6 -> 0.4.0
Date: Thu, 29 Aug 2024 17:27:19 +0000
Message-ID: <338233.patch.702ae3e74813@nixpkgs.nixlore.dev>
In-Reply-To: <338233@nixpkgs.nixlore.dev>
References: <338233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338233/commits/702ae3e748131bd87381f384985ecea66fa629ad
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/blockbook/default.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/blockbook/default.nix b/pkgs/servers/blockbook/default.nix
index dc9243f32024..f4ffeeb33471 100644
--- a/pkgs/servers/blockbook/default.nix
+++ b/pkgs/servers/blockbook/default.nix
@@ -1,33 +1,35 @@
 { lib
-, stdenv
 , buildGoModule
-, fetchFromGitHub
-, pkg-config
 , bzip2
+, fetchFromGitHub
 , lz4
-, rocksdb_6_23
+, nixosTests
+, pkg-config
+, rocksdb_7_10
 , snappy
+, stdenv
 , zeromq
 , zlib
-, nixosTests
 }:
 
 let
-  rocksdb = rocksdb_6_23;
+  rocksdb = rocksdb_7_10;
 in
 buildGoModule rec {
   pname = "blockbook";
-  version = "0.3.6";
-  commit = "5f8cf45";
+  version = "0.4.0";
+  commit = "b227dfe";
 
   src = fetchFromGitHub {
     owner = "trezor";
     repo = "blockbook";
     rev = "v${version}";
-    hash = "sha256-WwphMHFEuF5PavaPv+uc/k3DKT3P77Tr1WsOD1lJYck=";
+    hash = "sha256-98tp3QYaHfhVIiJ4xkA3bUanXwK1q05t+YNroFtBUxE=";
   };
 
-  vendorHash = "sha256-KJ92WztrtKjibvGBYRdnRag4XeZS4d7kyskJqD4GLPE=";
+  proxyVendor = true;
+
+  vendorHash = "sha256-n03eWWy+58KAbYnKxI3/ulWIpmR+ivtImQSqbe2kpYU=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -39,7 +41,7 @@ buildGoModule rec {
     "-X github.com/trezor/blockbook/common.buildDate=unknown"
   ];
 
-  tags = [ "rocksdb_6_16" ];
+  tags = [ "rocksdb_7_10" ];
 
   CGO_LDFLAGS = [
     "-L${stdenv.cc.cc.lib}/lib"
