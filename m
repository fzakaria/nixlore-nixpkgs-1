From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos-option: rewrite as a nix script, 2nd try
Date: Tue, 31 Dec 2024 22:31:47 +0000
Message-ID: <369151.c2566737887@nixpkgs.nixlore.dev>
In-Reply-To: <369151@nixpkgs.nixlore.dev>
References: <369151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369151#issuecomment-2566737887
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, it's the `toString ./nixos-option.nix`.
```
$ nix-instantiate -I nixpkgs=flake:git+file://$(pwd) --store /mnt '<nixpkgs>' -A nixos-option 
/nix/store/h3y1dif8kjrqsvqm8j29s3psw3bfd0v8-nixos-option.drv

$ nix-instantiate -I nixpkgs=flake:git+file://$(pwd) '<nixpkgs>' -A nixos-option 
/nix/store/ls4jvp80zh5xypkc2qfal8khchn88r23-nixos-option.drv
```
```
$ nix-diff /nix/store/ls4jvp80zh5xypkc2qfal8khchn88r23-nixos-option.drv /nix/store/h3y1dif8kjrqsvqm8j29s3psw3bfd0v8-nixos-option.drv
- /nix/store/ls4jvp80zh5xypkc2qfal8khchn88r23-nixos-option.drv:{out}
+ /nix/store/h3y1dif8kjrqsvqm8j29s3psw3bfd0v8-nixos-option.drv:{out}
• The environments do not match:
    nixosOptionNix=''
    /nix/store/lf4022bpwbw98fl4jk8rd82p454kmfv1-source/pkgs/by-name/ni/nixos-option/nixos-option.nix/mnt/nix/store/lf4022bpwbw98fl4jk8rd82p454kmfv1-source/pkgs/by-name/ni/nixos-option/nixos-option.nix
''
```
This is *sort of* a variant of the chroot bug that afflicts filesets, because I used flakes and `toString ./nixos-option.nix` in a flake ought to return the `/nix/store` path, not the `/mnt/nix/store` path. But if I weren't using flakes, `toString` would have resulted in something like `/home/will/nixpkgs/...` anyway, which is of course wrong. So even ignoring the chroot bug this code is wrong.
