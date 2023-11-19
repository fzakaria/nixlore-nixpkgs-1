From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pcre2-config` does not have patched shebangs
Date: Sun, 19 Nov 2023 17:33:47 +0000
Message-ID: <268542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268542
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`bin/pcre2-config` has a shebang of `#!/bin/sh`; I think this should be `#!/nix/store/something/bin/sh`.

`pcre2-config` segfaults on my system unless I change the shebang line to point to Nix's sh.

### Steps To Reproduce

Steps to reproduce the behavior:

```
$ nix build nixpkgs#pcre2.dev
$ head --lines 1 result/bin/pcre2-config
#!/bin/sh
```

### Expected behavior

The shebang should refer to Nix's copy of sh.

### Notify maintainers

@ttuegel 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-90-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixpkgs"`
 - channels(sam): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/sam/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268542
