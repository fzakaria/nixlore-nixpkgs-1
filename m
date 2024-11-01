From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] eternal-terminal: fix darwin build
Date: Fri, 01 Nov 2024 16:28:44 +0000
Message-ID: <352912.patch.8a620b38476b@nixpkgs.nixlore.dev>
In-Reply-To: <352912@nixpkgs.nixlore.dev>
References: <352912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352912/commits/8a620b38476b5ea29d0f992723ec87d016dbf702
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/eternal-terminal/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/networking/eternal-terminal/default.nix b/pkgs/tools/networking/eternal-terminal/default.nix
index 7a48cbe77529..c580d02a794f 100644
--- a/pkgs/tools/networking/eternal-terminal/default.nix
+++ b/pkgs/tools/networking/eternal-terminal/default.nix
@@ -8,6 +8,7 @@
 , protobuf
 , zlib
 , catch2
+, darwin
 }:
 
 stdenv.mkDerivation rec {
@@ -31,6 +32,8 @@ stdenv.mkDerivation rec {
     openssl
     protobuf
     zlib
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.libutil
   ];
 
   preBuild = ''
