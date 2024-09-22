From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Hardened Kernel updates for 2024-09-22
Date: Sun, 22 Sep 2024 20:01:07 +0000
Message-ID: <343751.c2366940436@nixpkgs.nixlore.dev>
In-Reply-To: <343751@nixpkgs.nixlore.dev>
References: <343751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343751#issuecomment-2366940436
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw the 5.4 hardened tests (`nixos/tests/kernel-generic.nix`) are repeatedly timing out for me with

```
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
```

Seems like something failed very early:

```
machine # [    3.785769] systemd[1]: dev-hugepages.mount: Failed to spawn executor: Argument list too long
machine # [    3.788689] systemd[1]: dev-hugepages.mount: Failed to spawn 'mount' task: Argument list too long
machine # [    3.790100] systemd[1]: dev-hugepages.mount: Failed with result 'resources'.
machine # [    3.791572] systemd[1]: Failed to mount Huge Pages File System.
```

5.15/5.10 are fine.

EDIT:

> Not sure which of these are regressions; I’ll try on x86_64-linux.

In my experience most of these will be hardened issues, not new regressions.
