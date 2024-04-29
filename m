From: "burdzwastaken" <burdzwastaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.go installation replaced with nixpkgs.texlivePackages.go
Date: Mon, 29 Apr 2024 12:13:41 +0000
Message-ID: <307739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307739
X-GitHub-Login: burdzwastaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After updating my environment which had `go` installed via `nix-env --install go` for testing it is being replaced via the `nixpkgs.texlivePackages.go` version when running `nix-env -u '*'`

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-env --install go
```
installing 'go-28628'
```
### Expected behavior
Golang to be installed at the following version like it was previously:
```
nixpkgs.go                         go-1.22.2
```
### Additional context
```
[] burdz@~: nix-env -qaP 'go'
nixos-unstable.go_1_21             go-1.21.9
nixpkgs.go_1_21                    go-1.21.9
nixos-unstable.go                  go-1.22.2
nixpkgs.go                         go-1.22.2
nixos-unstable.texlivePackages.go  go-28628
nixpkgs.texlivePackages.go         go-28628
```
It looks like this might have been introduced in https://github.com/NixOS/nixpkgs/pull/289854

### Workaround
```
[] burdz@~: nix-env --install --attr nixpkgs.go
replacing old 'go-28628'
installing 'go-1.22.2'
```
### Notify maintainers

@veprbl

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[] burdz@~: nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/mh3dkpww5py0fnrihk45pw7hvkj5fxxc-nix-info
copying path '/nix/store/mh3dkpww5py0fnrihk45pw7hvkj5fxxc-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-28-amd64, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.0`
 - channels(burdz): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/burdz/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307739
