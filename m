From: "Eddy (Eduard) Stefes" <eduard.stefes@ibm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl.configureScript: added correct march for openssl on s390x
Date: Tue, 13 May 2025 14:19:37 +0000
Message-ID: <406764.patch.d6d1e6cad39a@nixpkgs.nixlore.dev>
In-Reply-To: <406764@nixpkgs.nixlore.dev>
References: <406764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406764/commits/d6d1e6cad39a62610266547b5593c5a551d752f1
X-GitHub-Login: fneddy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Openssl on s390x needs to be compiled with `-march=z13` to enable aes
hardware intrinsics in the compiler.
---
 pkgs/development/libraries/openssl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 465f24ec2630..fc768886dcb7 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -122,6 +122,7 @@ let
             if lib.versionAtLeast version "3.2" then "linux32-riscv32" else "linux-latomic"
           }";
           riscv64-linux = "./Configure linux64-riscv64";
+          s390x-linux = "./Configure linux64-s390x -march=z13";
         }
         .${stdenv.hostPlatform.system} or (
           if stdenv.hostPlatform == stdenv.buildPlatform then
