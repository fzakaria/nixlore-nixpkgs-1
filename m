From: "Kevin_Chen" <108531516+Kevin-2483@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update easytier from 2.0.0 to 2.0.3
Date: Sun, 13 Oct 2024 12:40:52 +0000
Message-ID: <348251.patch.0e0b7da3c28f@nixpkgs.nixlore.dev>
In-Reply-To: <348251@nixpkgs.nixlore.dev>
References: <348251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348251/commits/0e0b7da3c28fda872ed29d62a042e735fcd408dd
X-GitHub-Login: BeyondtheApex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easytier/package.nix | 31 +++++++++++++---------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index d71d125afaf8..65548df03aea 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -1,15 +1,8 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  protobuf,
-  nix-update-script,
-  darwin,
-  withQuic ? false, # with QUIC protocol support
+{ lib, stdenv, fetchFromGitHub, rustPlatform, protobuf, nix-update-script
+, darwin, withQuic ? false, # with QUIC protocol support
 }:
-rustPlatform.buildRustPackage rec {
 
+rustPlatform.buildRustPackage rec {
   pname = "easytier";
   version = "2.0.3";
 
@@ -20,20 +13,24 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-0bS2VzddRZcFGmHugR0yXHjHqz06tpL4+IhQ6ReaU4Y=";
   };
 
+  # 使用占位符 cargoSha256，稍后通过 nix build 获取正确的哈希
   cargoHash = "sha256-AkEgEymgq2asxT4oR+NtGe8bUEPRUskVvwIJYrCD7xs=";
-
-
+  # protobuf 是编译时需要的原生依赖
   nativeBuildInputs = [ protobuf ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Security
-  ];
+  # 当在 macOS 上时，链接到 Apple 的安全框架
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin
+    [ darwin.apple_sdk.frameworks.Security ];
 
+  # 如果是 MIPS 平台，不使用默认特性并添加 MIPS 特性
   buildNoDefaultFeatures = stdenv.hostPlatform.isMips;
-  buildFeatures = lib.optional stdenv.hostPlatform.isMips "mips" ++ lib.optional withQuic "quic";
+  buildFeatures = lib.optional stdenv.hostPlatform.isMips "mips"
+    ++ lib.optional withQuic "quic";
 
-  doCheck = false; # tests failed due to heavy rely on network
+  # 测试依赖过多的网络支持，暂时禁用
+  doCheck = false;
 
+  # 自动更新脚本
   passthru.updateScript = nix-update-script { };
 
   meta = {
