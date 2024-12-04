From: "leroycep" <leroycep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stop setting $PAGER by default
Date: Wed, 04 Dec 2024 00:45:41 +0000
Message-ID: <361613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361613
X-GitHub-Login: leroycep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

NixOS is setting `PAGER` to `less` by default. I would prefer it not be set unless I explicitly ask for it.

## Steps To Reproduce

Steps to reproduce the behavior:
```source
$ env -i bash
bash-5.2$ echo $PAGER
less 
bash-5.2$ 
```
## Expected behavior
```source
$ env -i bash
bash-5.2$ echo $PAGER
bash-5.2$ 
```
## Additional context

I've been annoyed with [`jujutsu`](https://martinvonz.github.io/jj/latest/) for a bit because it would always open up the log in a temporary buffer. When I looked at the settings, I discovered that it was defaulted to passing [some flags to `less`](https://martinvonz.github.io/jj/latest/config/#pager) that make it way better to use. Neat! Now why wasn't I getting those flags?

The end of rabbit hole was these lines here:

https://github.com/NixOS/nixpkgs/blob/a2283c7a2e280fbaae9f9fec8cfa0e6259e0e056/nixos/modules/programs/environment.nix#L17-L23

## Metadata
```console
nu ❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/m1p78gqlc0pw3sdbz3rdhklzm0g26g96-stdenv-linux
copying path '/nix/store/m1p78gqlc0pw3sdbz3rdhklzm0g26g96-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241130.62c435d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-22.05"`
 - channels(geemili): `""`
 - nixpkgs: `/nix/store/ljk3wvwqqzbmz0pys49ii18qmsi5aibc-source`
```
## Notify maintainers

Not really sure who to @

- The person who originally made PAGER have a default value, as determined by `git log -S PAGER --oneline --reverse`: @edolstra
- last person to touch the specific line in `git blame`, though the change was unrelated: @acid-bong

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361613
