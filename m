From: "arturocs" <arturocs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: postman
Date: Sun, 25 May 2025 11:25:37 +0000
Message-ID: <410765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410765
X-GitHub-Login: arturocs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

NIXPKGS_ALLOW_UNFREE=1 nix-shell -I nixpkgs=channel:nixos-unstable -p postman

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/search?query=postman

### Relevant log output

```console
these 2 derivations will be built:
  /nix/store/i92fvdhnkpzdfwpxkycra00l0jxrflxl-postman-11.44.0.tar.gz.drv
  /nix/store/khczlfv2mgb1hd6qbjd6k7al2sxl6k0k-postman-11.44.0.drv
building '/nix/store/i92fvdhnkpzdfwpxkycra00l0jxrflxl-postman-11.44.0.tar.gz.drv'...

trying https://dl.pstmn.io/download/version/11.44.0/linux64
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download postman-11.44.0.tar.gz from any mirror
error: builder for '/nix/store/i92fvdhnkpzdfwpxkycra00l0jxrflxl-postman-11.44.0.tar.gz.drv' failed with exit code 1;
       last 17 log lines:
       >
       > trying https://dl.pstmn.io/download/version/11.44.0/linux64
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download postman-11.44.0.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/i92fvdhnkpzdfwpxkycra00l0jxrflxl-postman-11.44.0.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/khczlfv2mgb1hd6qbjd6k7al2sxl6k0k-postman-11.44.0.drv' failed to build
```

### Additional context

It looks like the download link for postman is broken

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8-cachyos, NixOS, 24.11 (Vicuna), 24.11.20250523.f09dede`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/ilqr95vggnjqpbh6r0fiz2dw43iljg93-source`


### Notify maintainers

@johnrichardrinehart @evanjs @tricktron @Craftzman7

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
GitHub: https://github.com/NixOS/nixpkgs/issues/410765
