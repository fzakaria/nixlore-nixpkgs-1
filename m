From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Sun, 03 Mar 2024 16:03:28 +0000
Message-ID: <292667.c1975206768@nixpkgs.nixlore.dev>
In-Reply-To: <292667@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#issuecomment-1975206768
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
index fb45fa9f53ef..f0105e2423f8 100644
--- a/pkgs/by-name/rk/rkbin/package.nix
+++ b/pkgs/by-name/rk/rkbin/package.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation rec {

   ROCKCHIP_TPL_RK3588 = "bin/rk35/rk3588_ddr_lp4_2112MHz_lp5_2736MHz_v1.12.bin";

+  BL31_RK3568 = "bin/rk35/rk3568_bl31_v1.43.elf";
+  ROCKCHIP_TPL_RK3568 = "bin/rk35/rk3566_ddr_1056MHz_v1.18.bin";
+
   meta = with lib; {
     description = "Rockchip proprietary bootloader blobs";
     homepage = "https://github.com/rockchip-linux/rkbin";
```
This does not work, also I had to change the revision:
```nix
let rkbin = pkgs.fetchFromGitHub {
  owner = "rockchip-linux";
  repo = "rkbin";
  rev = "70a4b3fc75053d10a2718a75591a2fe998a207de"; #"b4558da0860ca48bf1a571dd33ccba580b9abe23";
  hash = "sha256-ndnx/gzWkxuZ9g+l90ev9Dsai34H4SR1VewYzQpXzz8=";
  # hash = "sha256-KUZQaQ+IZ0OynawlYGW99QGAOmOrGt2CZidI3NTxFw8=";
 };
```
Because they were not available in the commented out revision. Looks like the newer ones are working though.
Its interesting because I got these to work before:
```
ROCKCHIP_TPL = "/bin/rk35/rk3566_ddr_1056MHz_v1.16.bin";
BL31 = "/bin/rk35/rk3568_bl31_v1.42.elf";
```


I'll try the 5 Plus next. That one's going to take a while to set up with the nvme and everything. Hopefully will get it to work by the end of today.
