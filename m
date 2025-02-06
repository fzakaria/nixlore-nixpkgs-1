From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.boxx
Date: Thu, 06 Feb 2025 17:29:06 +0000
Message-ID: <379872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379872
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Technically, this is an eval failure, not a build failure. Let me know, if I should have used a different issue template.

Currently, `boxx` doesn't seem to build for **any** of the python versions supported in nixpkgs.
```sh
for python_ver in 39 310 311 312 313 314; do
    echo ${python_ver};
    nix build \
        --no-link --print-out-paths --impure \
        "github:NixOS/nixpkgs/${sha}#python${python_ver}Packages.boxx" \
        >${python_ver}.stdout 2>${python_ver}.stderr
    echo $? > ${python_ver}.exit
done
tail -n-1 *.stderr
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python39Packages.boxx.x86_64-linux

### Relevant log output
```console
==> 39.stderr <==
       error: numpy-2.2.0 not supported for interpreter python3.9

==> 310.stderr <==
       error: propcache-0.2.1 not supported for interpreter python3.10

==> 311.stderr <==
       error: fn-0.4.3 not supported for interpreter python3.11

==> 312.stderr <==
       error: fn-0.4.3 not supported for interpreter python3.12

==> 313.stderr <==
       error: fn-0.4.3 not supported for interpreter python3.13

==> 314.stderr <==
       error: fn-0.4.3 not supported for interpreter python3.14
```
### Additional context

It seems that the upstream github repo was last updated 11 months ago and the outdated dependency (`fn`) was last updated 11 **years** ago.

Additionally, the `bpycv` and `zcs` packages by the same author are in a similar situation. They depend on `boxx` and as a consequence currently don't build on any python version.

Are these packages still worth maintaining? Apart from them depending on each other (and in tests), I wasn't able to find any other usages of them in nixpkgs. These packages should either be removed or fixed to work on versions of python that haven't reached their EOL.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250107.bbcf085`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@lucasew

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379872
