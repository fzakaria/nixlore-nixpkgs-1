From: "alexeyabel" <alexeyabel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jellyfin-web-10.9.1
Date: Fri, 17 May 2024 11:32:21 +0000
Message-ID: <312427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312427
X-GitHub-Login: alexeyabel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```
# nix-shell -p jellyfin-web
this derivation will be built:
  /nix/store/ly1wz958cf95y5dw3lfzd9qgkwvnm18k-jellyfin-web-10.9.1.drv
building '/nix/store/ly1wz958cf95y5dw3lfzd9qgkwvnm18k-jellyfin-web-10.9.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/3ayyj0rh5r8xp191hidpkbdvwfwyri6k-source
source root is source
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/1xs88xidxylq4dcz2s52lrnx9049izs0-jellyfin-web-10.9.1-npm-deps/package-lock.json
Fixing lockfile
Installing dependencies
npm ERR! code EBADENGINE
npm ERR! engine Unsupported engine
npm ERR! engine Not compatible with your version of node/npm: jellyfin-web@10.9.1
npm ERR! notsup Not compatible with your version of node/npm: jellyfin-web@10.9.1
npm ERR! notsup Required: {"node":">=20.0.0","npm":">=9.6.4","yarn":"YARN NO LONGER USED - use npm instead."}
npm ERR! notsup Actual:   {"npm":"10.2.4","node":"v18.19.1"}

npm ERR! Log files were not written due to an error writing to the directory: /nix/store/1xs88xidxylq4dcz2s52lrnx9049izs0-jellyfin-web-10.9.1-npm-deps/_logs
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`

error: builder for '/nix/store/ly1wz958cf95y5dw3lfzd9qgkwvnm18k-jellyfin-web-10.9.1.drv' failed with exit code 1
```

### Additional context

```
# nix-channel --list
agenix https://github.com/ryantm/agenix/archive/main.tar.gz
home-manager https://github.com/nix-community/home-manager/archive/release-23.11.tar.gz
nixos https://channels.nixos.org/nixos-23.11
```

### Notify maintainers

@nyanloutre 
@purcell 
@jojosch 

### Metadata

```console
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.7093.44072e24566c`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"agenix, home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312427
