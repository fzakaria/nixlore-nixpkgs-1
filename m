From: "Illusion65" <Illusion65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nss: fails to install provided programs, but no error msg on build/nix-shell -p
Date: Tue, 14 Jan 2025 12:38:17 +0000
Message-ID: <373725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373725
X-GitHub-Login: Illusion65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I'm running Caddy and need to provide **certutil** for self-signed certificates, but when I add either **nss** or **nss_latest** to my packages, the build completes with no errors, but the programs provided by **nss** are not available. I also tried with `nix-shell -p nss` - completes with no error, but **certutil** isn't available.

### Steps to reproduce

The simplest way to reproduce:

```
$ nix-shell -p nss
this path will be fetched (0.23 MiB download, 1.36 MiB unpacked):
  /nix/store/ylal7jslp1rjmavpp2szyd6xq4akc1zy-nss-3.101.2-dev
copying path '/nix/store/ylal7jslp1rjmavpp2szyd6xq4akc1zy-nss-3.101.2-dev' from 'https://cache.nixos.org'...

[nix-shell:~]$ command -v certutil

[nix-shell:~]$ certutil
The program 'certutil' is not in your PATH. It is provided by several packages.
You can make it available in an ephemeral shell by typing one of the following:
  nix-shell -p nss
  nix-shell -p nss_latest
```
I ran `nix-shell -v ...` but it produced much more output than I could reasonably analyze (I can provide that, if needed). I have a couple other servers (running 23.11 & 24.05), all produce the same results.

### Expected behaviour

I expected to have the programs provided by the package

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11.712148.edf04b75c13c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@mweinelt @ajs124 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373725
