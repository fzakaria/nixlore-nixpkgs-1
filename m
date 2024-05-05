From: "17314642" <17314642@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hashcat benchmark hangs on Intel GPU on 6.6+ kernels
Date: Sun, 05 May 2024 17:49:35 +0000
Message-ID: <309335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309335
X-GitHub-Login: 17314642
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`hashcat -b -m 0` hangs on 6.8 and 6.6 kernels on Intel ARC A770 with these messages in dmesg:
```
May 05 19:56:31 ms-7d48 kernel: Fence expiration time out i915-0000:03:00.0:hashcat[3446]:79c!
May 05 19:56:31 ms-7d48 kernel: Fence expiration time out i915-0000:03:00.0:hashcat[3446]:79a!
May 05 19:56:31 ms-7d48 kernel: Fence expiration time out i915-0000:03:00.0:hashcat[3446]:79a!
May 05 19:56:31 ms-7d48 kernel: Fence expiration time out i915-0000:03:00.0:hashcat[3446]:79e!
May 05 19:56:31 ms-7d48 kernel: Fence expiration time out i915-0000:03:00.0:hashcat[3446]:79c!
May 05 19:56:31 ms-7d48 kernel: Fence expiration time out i915-0000:03:00.0:hashcat[3446]:7a6!
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Have intel gpu
2. Use 6.8 or 6.6 linux kernel
3. nix-shell -p hashcat --run "hashcat -b -m 0" (also needs opencl stuff installed)
4. observe hang?

### Expected behavior
No hangs :)

### Additional context
I tried using 6.3 and 6.5 kernels on NixOS and it worked perfectly.
On Debian 12 using Linux kernel 6.6 installed from backports everything works perfectly, so I doubt it's i915 regression, maybe it has something to do with i915 compilation options. I'll try to further test it myself.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309335
