From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libarchive
Date: Sun, 31 Mar 2024 19:25:47 +0000
Message-ID: <300512.c2028883193@nixpkgs.nixlore.dev>
In-Reply-To: <300512@nixpkgs.nixlore.dev>
References: <300512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300512#issuecomment-2028883193
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forced a build on a few of my various NixOS boxes using `nix repl`.

```
nix-repl> :lf github:jcumming/nixpkgs/jcumming-unstable                                    
nix-repl> :b outputs.legacyPackages.x86_64-linux.libarchive.override {xarSupport = false;} 
```

note: will need to check this with xarSupport enabled... 

Succeeds on a Intel Tiger Lake machine: 

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.83, NixOS, 24.05 (Uakari), 24.05.20240331.c075b50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
```

Succeeds on an Intel Nehalem machine:

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.202, NixOS, 24.05 (Uakari), 24.05.20240331.c075b50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
```

Succeeds on an Intel Alder Lake machine:

```
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 24.05 (Uakari), 24.05.20240331.c075b50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
```

Succeeds on an Intel Haswell machine:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.153, NixOS, 24.05 (Uakari), 24.05.20240331.c075b50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
```

Succeeds on a (really slow) AMD Jaguar machine:

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.152, NixOS, 24.05 (Uakari), 24.05.20240331.c075b50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
```

FAILS on A Hetzner VM (claims to be `AMD EPYC Processor`)

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 24.05 (Uakari), 24.05.20240331.c075b50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
```

```
Totals:
  Tests run:              597
  Tests failed:             1
  Assertions checked:30794387
  Assertions failed:      202
  Skips reported:         177

Failing tests:
  522: test_write_filter_zstd (202 failures)
```

Will continue to investigate!
