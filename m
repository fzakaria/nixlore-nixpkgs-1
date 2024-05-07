From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package 4ti2 is missing dependency "which"
Date: Tue, 07 May 2024 05:38:12 +0000
Message-ID: <309745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309745
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The package `_4ti2` does not include some trivial required dependencies: such as `which`.

### Steps To Reproduce

Load 4ti2 in a pure shell. For example:
```nix
pkgs.stdenvNoCC.mkDerivation {
  name = "test";
  buildInputs = [ pkgs._4ti2 ];
}
```

The try running one of the included shell scripts:
```
[nix-shell:~/gitprojects/public/nixpkgs]$ markov

/nix/store/17qqfqyxgzldy94nix9rzj6p75mki704-4ti2-1.6.10/bin/markov: line 24: which: command not found
Error: Unable to find 4ti2 executable `4ti2int64'
```

### Expected behavior
It should show help output for 4ti2.

### Additional context

Source code:

https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/applications/science/math/4ti2/default.nix

### Notify maintainers

@AndersonTorres 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/rgykrcf1317564z15avkzv76g7c385m9-nix-info
copying path '/nix/store/rgykrcf1317564z15avkzv76g7c385m9-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.146.1-microsoft-standard-WSL2, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(paul): `"nixpkgs-23.11"`
 - nixpkgs: `/home/paul/.nix-defexpr/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309745
