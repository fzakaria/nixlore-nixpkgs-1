From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox*, thunderbird*: file collision due to identical app bundle names used for all flavors
Date: Sat, 01 Feb 2025 03:20:04 +0000
Message-ID: <378433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378433
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

This is what's happening when I try to install both firefox-beta-unwrapped and firefox-unwrapped into my Home Manager environment:

```
error: builder for '/nix/store/89h1jr4kl40slps9k48jfkmfih8p1m8g-home-manager-applications.drv' failed with exit code 255;
       last 1 log lines:
       > error: collision between `/nix/store/nn8rs5s3db8vrsaf046vl4j8fmxp2mim-firefox-beta-unwrapped-135.0b3/Applications/Firefox.app/Contents/MacOS/firefox' and `/nix/store/29b1h22xxkn70zv34s2r2r5k2hkppgwm-firefox-unwrapped-134.0.2/Applications/Firefox.app/Contents/MacOS/firefox'
       For full logs, run 'nix log /nix/store/89h1jr4kl40slps9k48jfkmfih8p1m8g-home-manager-applications.drv'.
error: 1 dependencies of derivation '/nix/store/yqsamchrfy9mhgjzaidk0nawsiknj30x-home-manager-files.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0qfcvf179b0wq50x2y6i72985cnggyn7-home-manager-generation.drv' failed to build
```

MacOS bundles are independent and can be installed at the same time. We should only make sure that each derivation uses its own unique name for the bundle.

### Steps to reproduce

Attempt to activate both `firefox-unwrapped` and `firefox-beta-unwrapped` on MacOS.

### Expected behaviour

Both are installed (each bundle uses its own unique name).

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/k57w2spd3h2849h8b4dqll8k755338bl-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/378433
