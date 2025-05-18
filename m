From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improvment request: zfs, translate kernel `makeFlags` to what zfs expects.
Date: Sun, 18 May 2025 15:19:46 +0000
Message-ID: <408428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408428
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently, we pass unchanged `kernelModuleMakeFlags` directly to zfs's `configure` script, but this is exactly correct.

zfs expects `CC` to be the compiler for compiling user space programs, equivalent to `HOSTCC` for the kernel. and the equivalent for `CC` would be `KERNEL_CC`:

https://github.com/openzfs/zfs/blob/e55225be3e2a49488a13e2d5247c071040466dd1/config/kernel.m4#L686-L695

I was trying to build the kernel with unwrapped clang, because of the constant warnings caused by `--target`. obviously the unwrapped compiler can't compile user space programs, thus zfs `configure` fails.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408428
