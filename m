From: "becknik" <becknik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fzf-git.sh` errornous postPatch sed statement
Date: Fri, 15 Mar 2024 17:05:43 +0000
Message-ID: <296200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296200
X-GitHub-Login: becknik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The build `postPatch` attribute of the last state of the [fzf-git.sh](https://github.com/NixOS/nixpkgs/blob/fdbbaf7ac306abd068efd678c17a4474d4f66382/pkgs/shells/fzf-git-sh/default.nix) package contains a `gnused` expression to substitute tool names with its Nix packages.
The scrip substitutes `\bgit\b` with the git package, which includes `^git@` and similar regex used in the script.

Script [snippet](https://github.com/junegunn/fzf-git.sh/blob/2b93e957684f7daca8b28cb74c9a7e7fc606e81e/fzf-git.sh#L88-L94):
```shell
  if [[ $remote_url =~ ^git@ ]]; then
    url=${remote_url%.git}
    url=${url#git@}
    url=https://${url/://}
  elif [[ $remote_url =~ ^http ]]; then
    url=${remote_url%.git}
  fi
```
Packaged script in my nix store:
```shell
  if [[ $remote_url =~ ^/nix/store/56avdjj95hlfxkhqrm9xnfjhz6l6z2ja-git-2.42.0/bin/git@ ]]; then
    url=${remote_url%./nix/store/56avdjj95hlfxkhqrm9xnfjhz6l6z2ja-git-2.42.0/bin/git}
    url=${url#/nix/store/56avdjj95hlfxkhqrm9xnfjhz6l6z2ja-git-2.42.0/bin/git@}
    url=https://${url/://}
  elif [[ $remote_url =~ ^http ]]; then
    url=${remote_url%./nix/store/56avdjj95hlfxkhqrm9xnfjhz6l6z2ja-git-2.42.0/bin/git}
  fi
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Build the package and inspect its output

### Expected behavior
The regex keys aren't substituted by the git binaries store location.

### Notify maintainers

@deejayem

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.7-xanmod1, NixOS, 23.11 (Tapir), 23.11.20240305.880992d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(jnnk): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296200
