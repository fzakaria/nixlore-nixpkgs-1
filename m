From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vale-ls: path to vale is hardcoded
Date: Fri, 21 Feb 2025 03:31:21 +0000
Message-ID: <383832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383832
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

If you want to change the path to vale, you have to override the inputs to the derivative, and this prevents nix using the cache. Which means vale-ls must be rebuilt.

I want to be able to override the `vale` binary so it will use my version that has been configured correctly for the additional styles.
```nix
            config = pkgs.writeText "vale.ini" ''
              minAlertLevel = suggestion
              Packages = Google, Readability

              [*]
              BasedOnStyles = Vale, Google, Readability
            '';
            vale = pkgs.vale.withStyles (s: [
              s.google
              s.readability
            ]);
            vale-wrapper = pkgs.writeShellScriptBin "vale" ''
              export VALE_CONFIG_PATH="${config}"
              exec ${vale}/bin/vale "$@"
            '';
            vale-ls = pkgs.vale-ls.override { vale = vale-wrapper; };
```
Alternatively, if there is some better way of configuring this via home-manager, I am all ears.

(also in theory should be able to set `configPath` config path parameter, which would be better then creating yet another wrapper; but this doesn't seem to work; see <https://github.com/errata-ai/vale-ls/issues/4>)

### Steps to reproduce

Try to get something like this working, without resorting to using `override`, which prevents downloading `vale-ls` from cache meaning it must be rebuilt.

### Expected behaviour

should be a cleaner way of overriding the vale binary used

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Not sure how to fix this, maybe use of an environment variable?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 24.11 (Vicuna), 24.11.20250106.3f0a8ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source`

### Notify maintainers

@foo-dogsquared @jansol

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
GitHub: https://github.com/NixOS/nixpkgs/issues/383832
