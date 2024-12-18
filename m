From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dpdk: apply patch for CVE-2024-11614
Date: Wed, 18 Dec 2024 19:08:24 +0000
Message-ID: <366259.patch.4ca8c943ac24@nixpkgs.nixlore.dev>
In-Reply-To: <366259@nixpkgs.nixlore.dev>
References: <366259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366259/commits/4ca8c943ac24e1107e304882d92858b9d08505ac
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.openwall.com/lists/oss-security/2024/12/17/3
---
 pkgs/by-name/dp/dpdk/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/dp/dpdk/package.nix b/pkgs/by-name/dp/dpdk/package.nix
index a0cea804b54e..ddff5c4bcb45 100644
--- a/pkgs/by-name/dp/dpdk/package.nix
+++ b/pkgs/by-name/dp/dpdk/package.nix
@@ -3,6 +3,7 @@
 , pkg-config, meson, ninja, makeWrapper
 , libbsd, numactl, libbpf, zlib, elfutils, jansson, openssl, libpcap, rdma-core
 , doxygen, python3, pciutils
+, fetchpatch
 , withExamples ? []
 , shared ? false
 , machine ? (
@@ -50,6 +51,14 @@ stdenv.mkDerivation rec {
     libbsd
   ];
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2024-11614.patch";
+      url = "https://git.dpdk.org/dpdk-stable/patch/?id=fdf13ea6fede07538fbe5e2a46fa6d4b2368fa81";
+      hash = "sha256-lD2mhPm5r1tWZb4IpzHa2SeK1DyQ3rwjzArRTpAgZAY=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs config/arm buildtools
   '';
