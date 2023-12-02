From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/40] dpdk: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:52:31 +0000
Message-ID: <271568.patch.4bc450b91f0f@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/4bc450b91f0f9b78d4c6fdfa6a066eebd53b3c81
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See nixos/nixpkgs#271473
---
 pkgs/os-specific/linux/dpdk/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
index 481cbfa40aa5..9dcaa7ff8662 100644
--- a/pkgs/os-specific/linux/dpdk/default.nix
+++ b/pkgs/os-specific/linux/dpdk/default.nix
@@ -10,7 +10,7 @@
 , numactl
 , libbpf
 , zlib
-, libelf
+, elfutils
 , jansson
 , openssl
 , libpcap
@@ -50,10 +50,11 @@ stdenv.mkDerivation {
     python3.pkgs.sphinx
     python3.pkgs.pyelftools
   ];
+
   buildInputs = [
     jansson
     libbpf
-    libelf
+    elfutils
     libpcap
     numactl
     openssl.dev
