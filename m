From: "66Ton99" <66Ton99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-interpreter: can't install
Date: Mon, 13 Jan 2025 18:28:04 +0000
Message-ID: <373518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373518
X-GitHub-Login: 66Ton99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I can't install open-interpreter with and without flakes

### Steps to reproduce

nix profile install nixpkgs#open-interpreter

### Expected behaviour

Must work without problems

### Screenshots

_No response_

### Relevant log output
```console
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'python3.12-open-interpreter-0.3.6'
         whose name attribute is located at /nix/store/qpjsygnxp61armwi0rhk3yw7wygc27ch-source/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'python3.12-open-interpreter-0.3.6'
         at /nix/store/qpjsygnxp61armwi0rhk3yw7wygc27ch-source/pkgs/stdenv/generic/make-derivation.nix:429:7:
          428|       depsHostHostPropagated      = elemAt (elemAt propagatedDependencies 1) 0;
          429|       propagatedBuildInputs       = elemAt (elemAt propagatedDependencies 1) 1;
             |       ^
          430|       depsTargetTargetPropagated  = elemAt (elemAt propagatedDependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘python3.12-pynput-1.7.7’ in /nix/store/qpjsygnxp61armwi0rhk3yw7wygc27ch-source/pkgs/development/python-modules/pynput/default.nix:70 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```
### Additional context

Macbook M4
Fresh install of nix

### System metadata

these 4 paths will be fetched (1.03 MiB download, 8.05 MiB unpacked):
  /nix/store/hi8pird1pj8d90bjpk2nihvqyjwv5lp0-DarwinTools-1
  /nix/store/8g3fxfd8h0xz72jf7hxkf157hq524k61-bash-interactive-5.2p37
  /nix/store/39qw3viiz7kni1kz66b20sc3hvrzad04-nix-info
  /nix/store/m1qnbq0pwlsbggjwwxwbq93ni8ila0gr-stdenv-darwin
copying path '/nix/store/hi8pird1pj8d90bjpk2nihvqyjwv5lp0-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/8g3fxfd8h0xz72jf7hxkf157hq524k61-bash-interactive-5.2p37' from 'https://cache.nixos.org'...
copying path '/nix/store/m1qnbq0pwlsbggjwwxwbq93ni8ila0gr-stdenv-darwin' from 'https://cache.nixos.org'...
copying path '/nix/store/39qw3viiz7kni1kz66b20sc3hvrzad04-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@happysalada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373518
