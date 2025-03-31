From: "tennysontbardwell" <tennysontbardwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R: no cairo support on `aarch64-darwin`
Date: Mon, 31 Mar 2025 19:53:28 +0000
Message-ID: <394997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394997
X-GitHub-Login: tennysontbardwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

`svg` cannot be used on mac.

During build, R decided to skip `cairo` despite `--with-cairo` being passed. This does not affect `x86_64-linux`.

### Steps to reproduce

```
$ nix-shell -p R --command 'Rscript -e "capabilities()[[\"cairo\"]]"'
[1] FALSE
```

### Expected behaviour

[1] TRUE

### Screenshots

_No response_

### Relevant log output

```console
https://gist.github.com/tennysontbardwell/e85340c9d0426d1263762924722d5c18
```

### Additional context

I attempted to add `cairo, glibmm, cairomm, pangomm` to the buildInputs, to no avail. I notice these two lines in the build:

```
checking whether pkg-config knows about cairo and pango... yes
configure: using static pangocairo
```
and
```
  Capabilities skipped:        cairo
```

I also noticed that another package used `ApplicationServices` when on darwin and using cairo
[codelink](https://github.com/NixOS/nixpkgs/blob/7ffe0edc685f14b8c635e3d6591b0bbb97365e6c/pkgs/development/libraries/pangomm/default.nix#L38). Perhaps that is relevant, or not.

### System metadata

these 2 paths will be fetched (0.01 MiB download, 0.10 MiB unpacked):
  /nix/store/1da2c6rrgy6vi6yw7x00ryncwmyf0s0p-DarwinTools-1
  /nix/store/cqw3z5z8vrz0m53c5v5ypganvmf82djb-nix-info
copying path '/nix/store/1da2c6rrgy6vi6yw7x00ryncwmyf0s0p-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/cqw3z5z8vrz0m53c5v5ypganvmf82djb-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.6`
 - nixpkgs: `/nix/store/jkbly0r78qgqgsi7znsxc8mbh8ydfq4n-source`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@jbedo @timokau @omasanori @7c6f434c @collares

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
GitHub: https://github.com/NixOS/nixpkgs/issues/394997
