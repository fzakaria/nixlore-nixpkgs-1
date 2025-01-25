From: "worried-networking" <worried-networking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Openllm: broken python3/cattrs override
Date: Sat, 25 Jan 2025 12:50:53 +0000
Message-ID: <376692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376692
X-GitHub-Login: worried-networking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The package has the below override for the `cattrs` package:
```nix
cattrs = super.cattrs.overridePythonAttrs (oldAttrs: rec {
  version = "23.1.2";
  build-system = [ super.poetry-core ];
  src = oldAttrs.src.override {
    rev = "refs/tags/v${version}";
    hash = "sha256-YO4Clbo5fmXbysxwwM2qCHJwO5KwDC05VctRVFruJcw=";
  };
});
```
This breaks the build because of the somewhat recent migration from the `rev` to `tag` in the cattr.

Unfortunately, that doesn't fix the build...
I tried switching from `rev` to `tag` locally, but, unfortunately, the package installation still fails. And I'm not sure how to proceed from here.

The next error is related to cattrs build:

Failure log
```
error: builder for '/nix/store/93pqmhik42c15sp6yrw32wl50pv5hha0-python3.12-cattrs-23.1.2.drv' failed with exit code 1;
       last 25 log lines:
       > Hunk #4 succeeded at 83 (offset -7 lines).
       > Hunk #5 succeeded at 101 (offset -7 lines).
       > Hunk #6 succeeded at 201 (offset -5 lines).
       > Hunk #7 succeeded at 215 (offset -5 lines).
       > Hunk #8 succeeded at 236 (offset -5 lines).
       > Hunk #9 succeeded at 281 (offset -5 lines).
       > Hunk #10 succeeded at 323 (offset -5 lines).
       > Hunk #11 succeeded at 345 (offset -5 lines).
       > Hunk #12 succeeded at 366 (offset -5 lines).
       > patching file tests/test_gen_dict.py
       > Hunk #1 succeeded at 163 (offset 3 lines).
       > Hunk #2 succeeded at 187 (offset 2 lines).
       > patching file tests/typed.py
       > Hunk #1 FAILED at 67.
       > Hunk #2 succeeded at 69 (offset -13 lines).
       > Hunk #3 succeeded at 79 (offset -13 lines).
       > Hunk #4 FAILED at 118.
       > Hunk #5 FAILED at 149.
       > Hunk #6 FAILED at 407.
       > Hunk #7 succeeded at 792 (offset -47 lines).
       > Hunk #8 succeeded at 807 (offset -47 lines).
       > Hunk #9 succeeded at 856 (offset -43 lines).
       > 4 out of 9 hunks FAILED -- saving rejects to file tests/typed.py.rej
       > patching file tests/untyped.py
       > Hunk #1 succeeded at 351 (offset -5 lines).
       For full logs, run 'nix log /nix/store/93pqmhik42c15sp6yrw32wl50pv5hha0-python3.12-cattrs-23.1.2.drv'.
error: 1 dependencies of derivation '/nix/store/r37h08sqk54qk4chf289waxz57pypnd8-python3.12-bentoml-1.3.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a3j7p8kmq704swiraf36gvpvpj3jcr27-openllm-0.6.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dn9hnljc7k9dxnrjk8jkxxbh6iyhzpmf-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/559c63l4mbyxn0jdw3ckrrp2g94s1p34-darwin-system-25.05.65cc1fa.drv' failed to build
```
From how I understand the situation, the `openllm` package is trying to install a previous version of `cattrs`, while the `cattrs` package itself is trying to install some patches related to the current version. That leads to patches' failures, and failure of the build. And for that reason, I'm not quite sure whether it's a problem with `openllm`, `cattrs`, or even `nixpkgs` core itself somehow. If you have any advice on that, please don't hesitate to share.

I did attempt to add `patches = [];` to the override, and it progressed the situation a little. But ultimately, the `cattrs` build has failed because of a few failed tests.

P.S. My experience with Nix is very limited, so apologies if I'm using any terminology incorrectly, or misunderstanding something.
P.P.S. If you could update the package to the latest version along the way, it'd be stupendous.

### Steps to reproduce

Try installing the openllm package

### Expected behaviour

The package installation works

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

       … while evaluating derivation 'darwin-system-25.05.65cc1fa'
         whose name attribute is located at /nix/store/8dh0832snzamw6wk2rdfjz29xdzgma49-source/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'activationScript' of derivation 'darwin-system-25.05.65cc1fa'
         at /nix/store/8whk89jz5g7d95m71n1l16yvzzjg6s5j-source/modules/system/default.nix:97:7:
           96|
           97|       activationScript = cfg.activationScripts.script.text;
             |       ^
           98|       activationUserScript = cfg.activationScripts.userScript.text;

       … while evaluating the option `system.activationScripts.script.text':

       … while evaluating definitions from `/nix/store/8whk89jz5g7d95m71n1l16yvzzjg6s5j-source/modules/system/activation-scripts.nix':

       … while evaluating the option `system.activationScripts.applications.text':

       … while evaluating definitions from `/nix/store/8whk89jz5g7d95m71n1l16yvzzjg6s5j-source/modules/system/applications.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: fetchFromGitHub requires one of either `rev` or `tag` to be provided (not both).
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/xxfbhl28ng6m79nhg5866xzrvv8awa2q-source`

### Notify maintainers

@happysalada @natsukium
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
GitHub: https://github.com/NixOS/nixpkgs/issues/376692
