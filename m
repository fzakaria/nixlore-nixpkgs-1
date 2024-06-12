From: "arthurk" <arthurk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-cli does not support SOCKS5 proxy
Date: Wed, 12 Jun 2024 13:37:33 +0000
Message-ID: <319326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319326
X-GitHub-Login: arthurk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using a SOCKS5 proxy the `az` command does not work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `export HTTPS_PROXY=socks5://localhost:1055`
2. run `az --version`
```
The command failed with an unexpected error. Here is the traceback:
Missing dependencies for SOCKS support.
Traceback (most recent call last):
...
requests.exceptions.InvalidSchema: Missing dependencies for SOCKS support.
```
### Additional context
Regular installation of azure-cli installs requests with socks `requests[socks]` (https://github.com/Azure/azure-cli/blob/5d6505a0842e879fc80bc5a4845b716e96b56313/src/azure-cli/requirements.py3.Linux.txt#L128) which installs PySocks (https://github.com/psf/requests/blob/0e322af87745eff34caffe4df68456ebc20d9068/setup.py#L125)

I'm not sure about the fix, but I think PySocks needs to be added to build inputs: https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/tools/admin/azure-cli/default.nix#L90

### Notify maintainers

@jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3, NixOS, 24.05 (Uakari), 24.05.20240609.2819fff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - channels(arthur): `""`
 - nixpkgs: `/nix/store/giq1qbcwfx5gq0g9jf6id0b3m55a860j-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319326
