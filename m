From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steghide: Fix build on clang 16
Date: Mon, 04 Nov 2024 03:22:48 +0000
Message-ID: <353566.patch.38a1f61cded9@nixpkgs.nixlore.dev>
In-Reply-To: <353566@nixpkgs.nixlore.dev>
References: <353566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353566/commits/38a1f61cded9f20b9f497be8960f8ad642ba4aac
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steghide/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/st/steghide/package.nix b/pkgs/by-name/st/steghide/package.nix
index 71e98ac10ac0..86cb3cfb4bb7 100644
--- a/pkgs/by-name/st/steghide/package.nix
+++ b/pkgs/by-name/st/steghide/package.nix
@@ -35,6 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
     cd src
   '';
 
+  # std::binary_function and std::unary_function has been removed in c++17
+  makeFlags = lib.optionals stdenv.cc.isClang [
+    "CXXFLAGS=-D_LIBCPP_ENABLE_CXX17_REMOVED_UNARY_BINARY_FUNCTION"
+  ];
+
   meta = with lib; {
     homepage = "https://github.com/museoa/steghide";
     description = "Open source steganography program";
