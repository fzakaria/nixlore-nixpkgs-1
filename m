From: "balthild" <balthild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: typesense: hash mismatch
Date: Sun, 06 Jul 2025 21:21:57 +0000
Message-ID: <423025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423025
X-GitHub-Login: balthild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

```
error: hash mismatch in fixed-output derivation '/nix/store/3q8ydvd6c7iryr6xq7ri8gnp3nph20w3-typesense-server-28.0-darwin-arm64.tar.gz.drv':
        likely URL: https://dl.typesense.org/releases/28.0/typesense-server-28.0-darwin-arm64.tar.gz
         specified: sha256-q+uOfNsyao8r2wea49vX8hJWWQYZdOfk7pB0e531FDA=
            got:    sha256-kOjO3kokmvaXr55wcQKUboYzzTSaF9Ye+tY/A4hNvsY=
```

### Steps to reproduce

```
nix-shell -p typesense
```

### Expected behaviour

build successfully

### Screenshots

_No response_

### Relevant log output

```console
❯ nix-shell -p typesense
fetching path input 'path:/nix/store/gfwa82ddpxsccq89rm4pnm2bk9y4cprp-source'
these 2 derivations will be built:
  /nix/store/3q8ydvd6c7iryr6xq7ri8gnp3nph20w3-typesense-server-28.0-darwin-arm64.tar.gz.drv
  /nix/store/qa09n67s5c17bf258krrnj65a6n0k7yj-typesense-28.0.drv
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/rc2ghg881pd2j4np3jq8plk7vdavx1xh-stdenv-darwin
copying path '/nix/store/rc2ghg881pd2j4np3jq8plk7vdavx1xh-stdenv-darwin' from 'https://cache.nixos.org'...
building '/nix/store/3q8ydvd6c7iryr6xq7ri8gnp3nph20w3-typesense-server-28.0-darwin-arm64.tar.gz.drv'...

trying https://dl.typesense.org/releases/28.0/typesense-server-28.0-darwin-arm64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 36.0M  100 36.0M    0     0  7905k      0  0:00:04  0:00:04 --:--:-- 8136k
error: hash mismatch in fixed-output derivation '/nix/store/3q8ydvd6c7iryr6xq7ri8gnp3nph20w3-typesense-server-28.0-darwin-arm64.tar.gz.drv':
        likely URL: https://dl.typesense.org/releases/28.0/typesense-server-28.0-darwin-arm64.tar.gz
         specified: sha256-q+uOfNsyao8r2wea49vX8hJWWQYZdOfk7pB0e531FDA=
            got:    sha256-kOjO3kokmvaXr55wcQKUboYzzTSaF9Ye+tY/A4hNvsY=
error: 1 dependencies of derivation '/nix/store/qa09n67s5c17bf258krrnj65a6n0k7yj-typesense-28.0.drv' failed to build
```

### Additional context

_No response_

### System metadata

```
fetching path input 'path:/nix/store/gfwa82ddpxsccq89rm4pnm2bk9y4cprp-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/balthild/.config/nix/nix.conf:/Users/balthild/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/balthild/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/mij4wyjifdn7ncpwjfliw6c1r1gzazfc-lix-2.91.3/share`
 - nixpkgs: `/nix/store/gfwa82ddpxsccq89rm4pnm2bk9y4cprp-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@oddlama

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423025
