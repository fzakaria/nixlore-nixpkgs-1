From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gxml-0.20.4 serialization test failing with GLib 2.84
Date: Sat, 17 May 2025 13:44:37 +0000
Message-ID: <407969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407969
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Set nixpkgs flake or channel to nixos-unstable at e06158e58f3adee28b139e9c2bcfcc41f8625b46, or a commit after adaa24fbf46737f3f1b5497bf64bae750f82942e.
2. Build gxml or any package that depends on it, such as planify.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/297141825

### Relevant log output

```console
> 10/10 serialization FAIL            0.59s   killed by signal 6 SIGABRT
        >
        > Ok:                 9
        > Expected Fail:      0
        > Fail:               1
        > Unexpected Pass:    0
        > Skipped:            0
        > Timeout:            0
        >
        > Full log written to /build/source/build/meson-logs/testlog.txt
         For full logs, run:
          nix log /nix/store/y83pg129v7zxbcdg9rj7ywxz5l90df9i-gxml-0.20.4.drv
```

### Additional context

This build failure only occured after updating the nixos-unstable flake input to commit e06158e58f3adee28b139e9c2bcfcc41f8625b46
The build worked beforehand when the input was pinned at adaa24fbf46737f3f1b5497bf64bae750f82942e

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.05 (Warbler), 25.05.20250513.adaa24f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/x9wnkly3k1gkq580m90jjn32q9f05q2v-source`

### Notify maintainers

@jmarmstrong1207 
@bobby285271 
@hedning 
@jtojnar 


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
GitHub: https://github.com/NixOS/nixpkgs/issues/407969
