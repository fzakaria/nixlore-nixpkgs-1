From: "turbotimon" <turbotimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: positron-bin
Date: Tue, 01 Jul 2025 07:19:37 +0000
Message-ID: <421404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421404
X-GitHub-Login: turbotimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

```
$ nix-shell -p positron-bin
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
# (some stuff omitted)
curl: (22) The requested URL returned error: 403
error: cannot download Positron-2025.05.0-75-x64.deb from any mirror
error: builder for '/nix/store/9gvbgpm7ykhm225gxa3g8z2z3xqa9ssv-Positron-2025.05.0-75-x64.deb.drv' failed with exit code 1;
       last 17 log lines:
       >
       > trying https://cdn.posit.co/positron/dailies/deb/x86_64/Positron-2025.05.0-75-x64.deb
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > error: cannot download Positron-2025.05.0-75-x64.deb from any mirror
       For full logs, run:
         nix log /nix/store/9gvbgpm7ykhm225gxa3g8z2z3xqa9ssv-Positron-2025.05.0-75-x64.deb.drv
error: 1 dependencies of derivation '/nix/store/8bh3x2w9lrif1z87fb6gl40smsy5c963-positron-bin-2025.05.0-75.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vzspq0an4jh9164nma8qa5y6yzn6vvlj-HPO-ForeST-fhsenv-rootfs.drv' failed to build
```

### Additional context

however, unstable works

### System metadata

```sh
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.804219.36ab78dab7da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/q0b32kq4djk8iz4bs93hkz3ldrnbvfbb-nixos-25.05/nixos`
```

### Notify maintainers

@b-rodrigues 
@detroyejr 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/421404
