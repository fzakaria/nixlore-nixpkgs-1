From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Fri, 15 Nov 2024 14:37:09 +0000
Message-ID: <355847.c2479033531@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2479033531
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good to know, though huge builds like kernel and its modules, chromium and firefox will obviously not work. And we'll possibly have to setup a blacklist else even individual contributors will hit their limits.

Building linux kernel is fine on Github Actions, the CPU time is sufficient, it takes less than 2 hours to build Jovian-NixOS linux kernel, and Github Actions offer max 6 hours per run.

The only concern is disk space, workarounds:

1) Bind mount `/mnt/nix` to `/nix`, `/mnt` is 66G free by default.
2) Set `build-dir = /nix/var` in `nix.conf`, by default nix use `/tmp` to hold `/build` in the sandbox, and takes up disk space in `/`, 20G free, not enough for building linux kernel.
3) Remove files we don't need, docker images, `/usr/local`, `/usr/share/swift`, etc. It's possible to get more than 63G free disk space in `/` without affecting nix.
4) Use BTRFS RAID0 to combine `/` and `/mnt`, and enable zstd compression, it's possible to get total 126G free disk space, and should be sufficient for most build tasks.

All of the above workarounds are implemented in https://github.com/azuwis/actions/blob/main/nix/prepare.sh.

Well, expect for 2), which can be set by:

```
    - uses: cachix/install-nix-action@v30
      with:
        extra_nix_config: |
          build-dir = /nix/var
```
