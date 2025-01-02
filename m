From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libx86emu: fix aarch64 build
Date: Thu, 02 Jan 2025 10:44:53 +0000
Message-ID: <370181.patch.f74e2eb08b7a@nixpkgs.nixlore.dev>
In-Reply-To: <370181@nixpkgs.nixlore.dev>
References: <370181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370181/commits/f74e2eb08b7a93def2c5614acd9a27263a1bfb2c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libx86emu/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libx86emu/package.nix b/pkgs/by-name/li/libx86emu/package.nix
index caea4869f04d..ada07a372ae9 100644
--- a/pkgs/by-name/li/libx86emu/package.nix
+++ b/pkgs/by-name/li/libx86emu/package.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation rec {
     "shared"
     "CC=${stdenv.cc.targetPrefix}cc"
   ];
+
+  NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
+
   enableParallelBuilding = true;
 
   installFlags = [
