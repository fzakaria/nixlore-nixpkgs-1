From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] disable tls on rv32nommu
Date: Tue, 07 May 2024 17:20:23 +0000
Message-ID: <309896.patch.c6193df4409c@nixpkgs.nixlore.dev>
In-Reply-To: <309896@nixpkgs.nixlore.dev>
References: <309896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309896/commits/c6193df4409c28832245b1937fc0f57b856f0888
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/configure-flags.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index b8dccf9fcc57..22e26c044fd6 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -256,6 +256,9 @@ let
       #   cc1: error: fp software completion requires '-mtrap-precision=i' [-Werror]
       "--disable-werror"
     ]
+    ++ lib.optionals (targetPlatform.config == "riscv32-unknown-linux-uclibc") [
+      "--disable-tls"
+    ]
   ;
 
 in configureFlags
