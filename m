From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sun, 16 Feb 2025 01:08:02 +0000
Message-ID: <367695.c2661174829@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2661174829
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can see, it looks for an `.a` file, but these files are compressed:

```
❯ ls -la /nix/store/c38lpnawr2gqv9b36kxz3i3kxpd0lhwp-composable_kernel-gfx1100-gfx1101-gfx1102-6.4.0-unstable-20241220/lib/
total 50008
dr-xr-xr-x 3 root root        8 Jan  1  1970 .
dr-xr-xr-x 5 root root        5 Jan  1  1970 ..
dr-xr-xr-x 3 root root        3 Jan  1  1970 cmake
-r--r--r-- 1 root root 15188707 Jan  1  1970 libdevice_conv_operations.a.zst
-r--r--r-- 1 root root  5324794 Jan  1  1970 libdevice_gemm_operations.a.zst
-r--r--r-- 1 root root  8996040 Jan  1  1970 libdevice_other_operations.a.zst
-r--r--r-- 1 root root 21561160 Jan  1  1970 libdevice_reduction_operations.a.zst
-r--r--r-- 1 root root    41782 Jan  1  1970 libutility.a
```
