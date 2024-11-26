From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Tue, 26 Nov 2024 08:21:31 +0000
Message-ID: <354535.c2499960460@nixpkgs.nixlore.dev>
In-Reply-To: <354535@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#issuecomment-2499960460
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does build fine right before this PR.

Relevant log when it succeeds:

```
[...]
EFI stub: Loaded initrd from LINUX_EFI_INITRD_MEDIA_GUID device path
loading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/iv0cw96ybnfncihnamdzhjlni6zr72xy-vm-run-stage2)
hwclock: select() to /dev/rtc0 to wait for clock tick timed out
tune2fs 1.47.1 (20-May-2024)
Setting maximal mount count to -1
Setting interval between checks to 0 seconds
Setting time filesystem last checked to Tue Nov 26 08:13:14 2024
[...]
```

The same part when it fails:

```
[...]
EFI stub: Loaded initrd from LINUX_EFI_INITRD_MEDIA_GUID device path
loading kernel modules...
mounting Nix store...
mounting host's build directory...
starting stage 2 (/nix/store/wmp357hsbipw1hv71q39l24aj50llvnj-vm-run-stage2)
hwclock: select() to /dev/rtc0 to wait for clock tick timed out
[   11.152361] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
[...]
```

This is happening in stage 2.

When I revert the `set -euo pipefail` we have added there, then it passes again.

In fact when I only remove the `set -e` here, then it passes again.

This means that the current tests throw an error somewhere - but silently so. Imho, this PR just revealed a different problem. I am investigating further.
