From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: fix links to directories
Date: Sun, 28 Jan 2024 03:03:16 +0000
Message-ID: <283110.c1913427241@nixpkgs.nixlore.dev>
In-Reply-To: <283110@nixpkgs.nixlore.dev>
References: <283110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283110#issuecomment-1913427241
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The offending dmesg line is:
```
Direct firmware load for amdgpu/psp_13_0_4_toc.bin failed with error -2
```
Before this change:
```
   <firmware>/lib/firmware/amdgpu/psp_13_0_4_toc.bin.xz
-> <linux-firmware-20240115-xz>/lib/firmware/amdgpu/psp_13_0_4_toc.bin.xz
-> psp_13_0_11_toc.bin.xz
```
After this change:
```
   <firmware>/lib/firmware/amdgpu/psp_13_0_4_toc.bin.xz does not exist
   <firmware>lib/firmware/amdgpu/psp_13_0_4_toc.bin
-> <linux-firmware-20240115-xz>/lib/firmware/amdgpu/psp_13_0_4_toc.bin
-> psp_13_0_11_toc.bin
```
