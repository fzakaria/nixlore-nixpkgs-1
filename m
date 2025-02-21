From: "suimong" <suimong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rapidgzip
Date: Fri, 21 Feb 2025 02:32:18 +0000
Message-ID: <383822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383822
X-GitHub-Login: suimong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix build nixpkgs#rapidgzip`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/290537710

### Relevant log output
```console
error: builder for '/nix/store/yslkha0ic9kcymw8g3g7q6lspm31p7x6-python3.12-rapidgzip-0.14.3.drv' failed with exit code 1;
       last 25 log lines:
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       >
       > Rapidgzip build options:
       > Final rapidgzip build configuration:
       >   isal: enable
       >   zlib: enable
       >   rpmalloc: enable
       >   cxxopts: enable
       > [1/1] Cythonizing rapidgzip.pyx
       > running egg_info
       > writing rapidgzip.egg-info/PKG-INFO
       > writing dependency_links to rapidgzip.egg-info/dependency_links.txt
       > writing entry points to rapidgzip.egg-info/entry_points.txt
       > writing top-level names to rapidgzip.egg-info/top_level.txt
       > file rapidgzip.py (for module rapidgzip) not found
       > reading manifest file 'rapidgzip.egg-info/SOURCES.txt'
       > reading manifest template 'MANIFEST.in'
       > adding license file 'LICENSE-APACHE'
       > adding license file 'LICENSE-MIT'
       > writing manifest file 'rapidgzip.egg-info/SOURCES.txt'
       >
       > ERROR Missing dependencies:
       > 	setuptools<72,>=61.2
       For full logs, run 'nix log /nix/store/yslkha0ic9kcymw8g3g7q6lspm31p7x6-python3.12-rapidgzip-0.14.3.drv'.
```
### Additional context

`rapidgzip` requires `setuptools < 72` as noted here: https://github.com/mxmlnkn/rapidgzip/blob/fdd5a88f59c2314f039c1327a2b150da86ed890a/python/rapidgzip/pyproject.toml#L7. `setuptools` on both stable and unstable channels are greater than 72

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 24.11 (Vicuna), 24.11.20250105.cbd8ec4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yjx/.config/nix/nix.conf:/nix/store/r14jfdrh7jq9gwr43qdb3cih0whjv885-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yjx/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yjx/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yjx/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6dxshp2qaas92v7d36baf7y95q0v98dn-lix-2.91.1/share`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@mxmlnkn
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383822
