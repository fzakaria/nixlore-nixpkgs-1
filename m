From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: AMD GPU fails after firmware update
Date: Fri, 20 Jun 2025 08:52:17 +0000
Message-ID: <418212.c2990327648@nixpkgs.nixlore.dev>
In-Reply-To: <418212@nixpkgs.nixlore.dev>
References: <418212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418212#issuecomment-2990327648
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw these errors:

```
Jun 20 01:45:05 caladan kernel: amdgpu 0000:17:00.0: amdgpu: failed to load ucode DMCUB(0x3D)
Jun 20 01:45:05 caladan kernel: amdgpu 0000:17:00.0: amdgpu: psp gfx command LOAD_IP_FW(0x6) failed and response status is (0xFFFF0008)
```

and found this issue when searching.

Interestingly enough, aside from the errors, my setup seems to be working.  I have a 9070 XT and a 9950X3D (with integrated graphics) using the discrete card as the primary on a single, display port connected monitor.  I just upgraded to 6.15.3 tracking the kernel (and ZFS module) on the master branch.

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`
```

May be worth trying also to see if your results vary with this latest kernel.
