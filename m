From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/meta: add platform constraints algebra
Date: Tue, 01 Jul 2025 16:43:39 +0000
Message-ID: <348238.c3024782931@nixpkgs.nixlore.dev>
In-Reply-To: <348238@nixpkgs.nixlore.dev>
References: <348238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348238#issuecomment-3024782931
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a quick and dirty hack by sed-patching the most common trivial cases of all, unix, linux++darwin, linux and darwin.

Merge base:

```
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 hyperfine --warmup 10 -- "nix-instantiate nixos/release.nix -A iso_minimal.x86_64-linux"
Benchmark 1: nix-instantiate nixos/release.nix -A iso_minimal.x86_64-linux
  Time (mean ± σ):     13.437 s ±  0.119 s    [User: 5.799 s, System: 2.197 s]
  Range (min … max):   13.283 s … 13.706 s    10 runs
```

My PR with 12902 packages hacked:

```
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 hyperfine --warmup 10 -- "nix-instantiate nixos/release.nix -A iso_minimal.x86_64-linux"
Benchmark 1: nix-instantiate nixos/release.nix -A iso_minimal.x86_64-linux
  Time (mean ± σ):     13.465 s ±  0.119 s    [User: 5.823 s, System: 2.187 s]
  Range (min … max):   13.293 s … 13.667 s    10 runs
```

(also: wth, 13s eval for the minimal ISO‽ It was 6s on the previous merge base..)

Sed script used:

```
s/platforms =\s*(with (lib)?(platforms;\s*))?(\S+all);/platforms = lib.platforms.all; platformConstraints = with lib.meta.platform.constraints; ANY;/g
s/platforms =\s*(with (lib)?(platforms;\s*))?(\S+linux);/platforms = lib.platforms.all; platformConstraints = with lib.meta.platform.constraints; isLinux;/g
s/platforms =\s*(with (lib)?(platforms;\s*))?(\S+darwin);/platforms = lib.platforms.all; platformConstraints = with lib.meta.platform.constraints; isDarwin;/g
s/platforms =\s*(with (lib)?(platforms;\s*))?(\S+unix);/platforms = lib.platforms.all; platformConstraints = with lib.meta.platform.constraints; isUnix;/g
s/platforms = (\S+linux)\s*\+\+\s*(\S+darwin);/platforms = lib.platforms.all; platformConstraints = with lib.meta.platform.constraints; OR [ isLinux isDarwin ];/g
s/platforms = (\S+darwin)\s*\+\+\s*(\S+linux);/platforms = lib.platforms.all; platformConstraints = with lib.meta.platform.constraints; OR [ isLinux isDarwin ];/g
```

cmdline to hack:

```
fd --extension nix . pkgs/ | xargs -P 10 sed -i -E -f 'constraints.sed' 
```
