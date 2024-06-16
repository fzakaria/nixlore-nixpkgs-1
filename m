From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: Allow overriding dependencies
Date: Sun, 16 Jun 2024 22:59:52 +0000
Message-ID: <320261.r2121624907@nixpkgs.nixlore.dev>
In-Reply-To: <320261@nixpkgs.nixlore.dev>
References: <320261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320261#pullrequestreview-2121624907
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good. 0 builds for nixpkgs-review

Result of `nixpkgs-review pr 320261` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

tried a few overrides and the correct things looked like they were being rebuilt.

```
$  nix-build -E 'with import ./. {}; llvmPackages_18.override { lua5_3 = lua5_3.overrideAttrs { foo =1; };}'
these 4 derivations will be built:
  /nix/store/z7vxw6cgh4gzhk5w44x90jnmml3ih0n4-utils.sh.drv
  /nix/store/784hhifl221ny531a8kzpbj3hmw7msdy-lua-5.3.6.drv
  /nix/store/n8sr8zdj4g3gxlmjqg85zhknb1s203fp-lldb-18.1.7.drv
  /nix/store/r7926xvs7abds7m2mjwrbyvy26g9nk6z-lldb-manpages-18.1.7.drv
```

```
$ nix-build -E 'with import ./. {}; llvmPackages_18.override { lit = lit.overrideAttrs { foo =1; };}'
these 4 derivations will be built:
  /nix/store/9zg056a72jkwrhvg2zz8yjpfp5751i0c-python3.11-lit-17.0.6.drv
  /nix/store/58qg67s9a06ci66r77sjsn8174i4s9zb-lldb-18.1.7.drv
  /nix/store/aizdk1y7ksv4pd93dwhd0kp43h4fk4d0-lldb-manpages-18.1.7.drv
  /nix/store/gp963g3pbn4a1z9fgxhaam2fiafnl6sm-openmp-18.1.7.drv
```

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
