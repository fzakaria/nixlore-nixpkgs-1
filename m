From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] add musl cross
Date: Tue, 07 May 2024 17:20:24 +0000
Message-ID: <309896.patch.0fbd177a409b@nixpkgs.nixlore.dev>
In-Reply-To: <309896@nixpkgs.nixlore.dev>
References: <309896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309896/commits/0fbd177a409b20adec5e335c6e3e5a4e8930d14a
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix                |  9 ++++++++-
 pkgs/os-specific/linux/musl/default.nix | 15 ++++++++-------
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index cb9a01957852..a4c9a7e14a6c 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -135,7 +135,7 @@ rec {
   };
 
   riscv32-nommu = {
-    config = "riscv32-unknown-linux-uclibc";
+    config = "riscv32-linux-uclibc";
     libc = "uclibc";
     gcc.arch = "rv32ima";
     gcc.abi = "ilp32";
@@ -146,6 +146,13 @@ rec {
     '';
   };
 
+  riscv32-nommu-musl = {
+    config = "riscv32-linux-musl";
+    libc = "musl";
+    gcc.arch = "rv32ima";
+    gcc.abi = "ilp32";
+  };
+
   mips64-embedded = {
     config = "mips64-none-elf";
     libc = "newlib";
diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index 9f7867065ea8..4ee2d1881e3e 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -44,11 +44,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "musl";
-  version = "1.2.3";
+  version = "1.2.5";
 
   src = fetchurl {
     url    = "https://musl.libc.org/releases/${pname}-${version}.tar.gz";
-    sha256 = "sha256-fVsLYGJSHkYn4JnkydyCSNMqMChelZt+7Kp4DPjP1KQ=";
+    sha256 = "sha256-qaEYu+hNh2TaDqDSizqz+uhHf8fkCF2QECuFlvx8deQ=";
   };
 
   enableParallelBuilding = true;
@@ -73,12 +73,12 @@ stdenv.mkDerivation rec {
     })
 
     # fix parsing lines with optional fields in fstab etc. NOTE: Remove for the next release since it has been merged upstream
-    (fetchurl {
-      url = "https://git.musl-libc.org/cgit/musl/patch/?id=751bee0ee727e8d8b003c87cff77ac76f1dbecd6";
-      sha256 = "sha256-qCw132TCSaZrkISmtDb8Q8ufyt8sAJdwACkvfwuoi/0=";
-    })
+    #(fetchurl {
+    #  url = "https://git.musl-libc.org/cgit/musl/patch/?id=751bee0ee727e8d8b003c87cff77ac76f1dbecd6";
+    #  sha256 = "sha256-qCw132TCSaZrkISmtDb8Q8ufyt8sAJdwACkvfwuoi/0=";
+    #})
   ];
-  CFLAGS = [ "-fstack-protector-strong" ]
+  CFLAGS = [ "-fstack-protector-strong" "-DDL_NOMMU_SUPPORT=1" ]
     ++ lib.optional stdenv.hostPlatform.isPower "-mlong-double-64";
 
   configureFlags = [
@@ -155,6 +155,7 @@ stdenv.mkDerivation rec {
       "microblaze-linux" "microblazeel-linux" "mips-linux" "mips64-linux"
       "mipsel-linux" "mips64el-linux" "powerpc64-linux" "powerpc64le-linux"
       "riscv64-linux" "s390x-linux"
+      "riscv32-linux"
     ];
     maintainers = with maintainers; [ thoughtpolice dtzWill ];
   };
