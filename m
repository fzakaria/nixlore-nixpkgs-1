From: "NapoleonWils0n" <NapoleonWils0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: davinci-resolve due to a hash mismtach
Date: Fri, 04 Jul 2025 16:34:45 +0000
Message-ID: <422461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422461
X-GitHub-Login: NapoleonWils0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Davinci Resolve 20 doesnt build for me using the unstable branch due to a hash mismtach

the issue is this line in the package.nix
which has this hash sha256-JM/V449KUEXuQmRpyQC2z9DRmID7hJ3Mnt5N6p/HOXA=

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/da/davinci-resolve/package.nix#L62

running home-manager switch gives this error using flakes

specified: sha256-JM/V449KUEXuQmRpyQC2z9DRmID7hJ3Mnt5N6p/HOXA=
got:    sha256-hL5zTxJXTzXO1tOYrrRDrUbV5HWdN+GP9SYZdvVoqBQ=

so the hash for the zip has changed but the package.nix file hasnt been updated with the new hash and so it doesnt build

im using home-manager with the unstable branch and flakes

i have tried about 7 or 8 times over the last couple of weeks and at the end of the build process it always fails 
 with this error, which i added to the log as well

home-manager switch --flake '.#djwilcox@pollux'
warning: Git tree '/home/djwilcox/git/nixos/nixos-dotfiles' is dirty
error: hash mismatch in fixed-output derivation '/nix/store/v887vwfcxwjgbvfk5zkr3xj9yw409pcd-davinci-resolve-src.zip.drv':
         specified: sha256-JM/V449KUEXuQmRpyQC2z9DRmID7hJ3Mnt5N6p/HOXA=
            got:    sha256-Ojzwh9LILfUbksQo/4It64SRZnRg+gG63kUY9Q8e1A0=
error: 1 dependencies of derivation '/nix/store/1gxpvr02br5qkkj7rjma8q2wdiwv1kfg-davinci-resolve-20.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/04a1q4g1xr2q8hbhnp6ndmk0z7xz0iv5-davinci-resolve-20.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/16gpms73iv1yndgf5m9qbbp23r4609q4-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v07md0wnnmwar2jy87dkq8n5jbjwdwvn-home-manager-generation.drv' failed to build

for the moment i have pinned davinci resolve to the last commit that worked for

https://github.com/NapoleonWils0n/nixos-dotfiles/blob/master/flake.nix

https://github.com/NapoleonWils0n/nixos-dotfiles/blob/master/flake.lock

https://github.com/NapoleonWils0n/nixos-dotfiles/blob/master/.config/home-manager/home.nix

this is the last hash that worked for me
which i have used in my flake.nix to pin Davinci Resolve

github:nixos/nixpkgs/ee930f9755f58096ac6e8ca94a1887e0534e2d81

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
home-manager switch --flake '.#djwilcox@pollux'
warning: Git tree '/home/djwilcox/git/nixos/nixos-dotfiles' is dirty
error: hash mismatch in fixed-output derivation '/nix/store/v887vwfcxwjgbvfk5zkr3xj9yw409pcd-davinci-resolve-src.zip.drv':
         specified: sha256-JM/V449KUEXuQmRpyQC2z9DRmID7hJ3Mnt5N6p/HOXA=
            got:    sha256-Ojzwh9LILfUbksQo/4It64SRZnRg+gG63kUY9Q8e1A0=
error: 1 dependencies of derivation '/nix/store/1gxpvr02br5qkkj7rjma8q2wdiwv1kfg-davinci-resolve-20.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/04a1q4g1xr2q8hbhnp6ndmk0z7xz0iv5-davinci-resolve-20.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/16gpms73iv1yndgf5m9qbbp23r4609q4-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v07md0wnnmwar2jy87dkq8n5jbjwdwvn-home-manager-generation.drv' failed to build
```

### Additional context

i see Davinci Resolve 20.01 is out so i have to check when the package.nix is updated with the new zip

### System metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.11 (Xantusia), 25.11.20250630.3016b4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source`

### Notify maintainers

@amarshall @jshcmpbll @orivej @XBagon

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

i have had this error about 7 or 8 times, and didnt change anything in my config

i also manaully downloaded Davinci Resolve 20 and calculated the hash

`sha256sum DaVinci_Resolve_20.0_Linux.zip`

output

76edc0664ce3a7be7eb74cc6a213f6e91c81c1774a4bfcdfc8604f2fb7262b64  

nix sri from sha256sum

`nix-hash --to-sri --type sha256 76edc0664ce3a7be7eb74cc6a213f6e91c81c1774a4bfcdfc8604f2fb7262b64`

which outputs this

sha256-du3AZkzjp75+t0zGohP26RyBwXdKS/zfyGBPL7cmK2Q=

which is actually a different hash than in the error

         specified: sha256-JM/V449KUEXuQmRpyQC2z9DRmID7hJ3Mnt5N6p/HOXA=
            got:    sha256-Ojzwh9LILfUbksQo/4It64SRZnRg+gG63kUY9Q8e1A0=

not sure i calculated correctly but thought id mention it 


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422461
