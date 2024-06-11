From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftrace: add glibc.dev to default includes
Date: Tue, 11 Jun 2024 10:11:17 +0000
Message-ID: <319033.patch.771b6e02d87d@nixpkgs.nixlore.dev>
In-Reply-To: <319033@nixpkgs.nixlore.dev>
References: <319033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319033/commits/771b6e02d87d6c9f928ca46507ed89631bb53670
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the $out/bin/tcpconnect.bt and friends work again.

Unrelated; But we e still get a weird WARNING about kernel headers not found
which is a bit strange to me as

https://github.com/bpftrace/bpftrace/pull/3156 mentions
this WARNING only should be printed if kernel headers are
neccesery but we don't need them as we use BTF

$ sudo ./result/bin/tcpconnect.bt
WARNING: Could not find kernel headers in  or . To specify a particular path to kernel headers, set the env variables BPFTRACE_KERNEL_SOURCE and, optionally, BPFTRACE_KERNEL_BUILD if the kernel was built in a different directory than its source. To create kernel headers run 'modprobe kheaders', which will create a tar file at /sys/kernel/kheaders.tar.xz
Attaching 2 probes...
Tracing tcp connections. Hit Ctrl-C to end.
TIME     PID      COMM             SADDR                                   SPORT  DADDR                                   DPORT
---
 pkgs/by-name/bp/bpftrace/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bp/bpftrace/package.nix b/pkgs/by-name/bp/bpftrace/package.nix
index bc5aab6a9406..34109b392ae3 100644
--- a/pkgs/by-name/bp/bpftrace/package.nix
+++ b/pkgs/by-name/bp/bpftrace/package.nix
@@ -2,7 +2,9 @@
 , llvmPackages, elfutils, bcc
 , libbpf, libbfd, libopcodes
 , cereal, asciidoctor
+, glibc
 , cmake, pkg-config, flex, bison
+, makeWrapper
 , util-linux
 , nixosTests
 }:
@@ -30,6 +32,7 @@ stdenv.mkDerivation rec {
     cmake pkg-config flex bison
     llvmPackages.llvm.dev
     util-linux
+    makeWrapper
   ];
 
   # tests aren't built, due to gtest shenanigans. see:
@@ -48,6 +51,7 @@ stdenv.mkDerivation rec {
   # Pull BPF scripts into $PATH (next to their bcc program equivalents), but do
   # not move them to keep `${pkgs.bpftrace}/share/bpftrace/tools/...` working.
   postInstall = ''
+    wrapProgram $out/bin/bpftrace --add-flags "-I ${glibc.dev}/include"
     ln -sr $out/share/bpftrace/tools/*.bt $out/bin/
     # do not use /usr/bin/env for shipped tools
     # If someone can get patchShebangs to work here please fix.
