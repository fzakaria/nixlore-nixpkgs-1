From: "langsjo" <roylangsjo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blockbook: 0.4.0 -> 0.5.0
Date: Tue, 20 May 2025 14:50:57 +0000
Message-ID: <409089.patch.bd14f3bc3d07@nixpkgs.nixlore.dev>
In-Reply-To: <409089@nixpkgs.nixlore.dev>
References: <409089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409089/commits/bd14f3bc3d07ae43b0849066c3c44843e1d138d8
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blockbook/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bl/blockbook/package.nix b/pkgs/by-name/bl/blockbook/package.nix
index b246fc368970..b7c42cea07cd 100644
--- a/pkgs/by-name/bl/blockbook/package.nix
+++ b/pkgs/by-name/bl/blockbook/package.nix
@@ -6,31 +6,28 @@
   lz4,
   nixosTests,
   pkg-config,
-  rocksdb_7_10,
+  rocksdb,
   snappy,
   stdenv,
   zeromq,
   zlib,
 }:
 
-let
-  rocksdb = rocksdb_7_10;
-in
 buildGoModule rec {
   pname = "blockbook";
-  version = "0.4.0";
+  version = "0.5.0";
   commit = "b227dfe";
 
   src = fetchFromGitHub {
     owner = "trezor";
     repo = "blockbook";
     rev = "v${version}";
-    hash = "sha256-98tp3QYaHfhVIiJ4xkA3bUanXwK1q05t+YNroFtBUxE=";
+    hash = "sha256-8/tyqmZE9NJWGg7zYcdei0f1lpXfehy6LM6k5VHW33g=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-n03eWWy+58KAbYnKxI3/ulWIpmR+ivtImQSqbe2kpYU=";
+  vendorHash = "sha256-W29AvzfleCYC2pgHj2OB00PWBTcD2UUDbDH/z5A3bQ4=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -49,7 +46,7 @@ buildGoModule rec {
     "-X github.com/trezor/blockbook/common.buildDate=unknown"
   ];
 
-  tags = [ "rocksdb_7_10" ];
+  tags = [ "rocksdb_9_10" ];
 
   CGO_LDFLAGS = [
     "-L${lib.getLib stdenv.cc.cc}/lib"
