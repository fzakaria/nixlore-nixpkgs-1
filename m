From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] swift: throw on unsupported arch
Date: Fri, 27 Jun 2025 06:18:01 +0000
Message-ID: <420442.patch.61593a72a0c4@nixpkgs.nixlore.dev>
In-Reply-To: <420442@nixpkgs.nixlore.dev>
References: <420442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420442/commits/61593a72a0c467ce64150a203c5b72650d59ae16
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/compiler/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index c23b8e0877f5..993ca970c06e 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -484,6 +484,7 @@ stdenv.mkDerivation {
             "aarch64" = "AArch64";
           }
           .${targetPlatform.parsed.cpu.name}
+            or (throw "Unsupported CPU architecture: ${targetPlatform.parsed.cpu.name}")
         }
       "
       buildProject llvm llvm-project/llvm
