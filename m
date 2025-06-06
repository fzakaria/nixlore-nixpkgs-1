From: "agoose77" <agoose77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: helvetica-neue-lt-std
Date: Fri, 06 Jun 2025 13:03:35 +0000
Message-ID: <414512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414512
X-GitHub-Login: agoose77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version
`unstable` (`c2a03962b8e24e669fb37b7df10e7c79531ff1a4`)

### Steps to reproduce

We seem to be using a web-archive link to a font in this recipe https://github.com/Artturin/nixpkgs/blob/master/pkgs/data/fonts/helvetica-neue-lt-std/default.nix, which does not resolve for me.

As an aside, it seems a questionable use of third-party resources to link to a web-archive resource as part of a package definition that potentially many people will be using.

See also https://github.com/NixOS/nixpkgs/issues/109582

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
evaluating derivation 'git+file:///home/angus/nix-config#homeConfigurations."angus@nixos"evaluating derierror: builder for '/nix/store/rfz80iz398xvmnvgbvc16wv8p8rkan72-source.drv' failed with exit code 1;
       last 16 log lines:
       >
       > trying https://web.archive.org/web/20190823153624/http://ephifonts.com/downloads/helvetica-neue-lt-std.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:05 --:--:--     0
       > curl: (22) The requested URL returned error: 503
       > Warning: Problem : HTTP error. Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:09 --:--:--     0
       > curl: (22) The requested URL returned error: 503
       > Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:12 --:--:--     0
       > curl: (22) The requested URL returned error: 500
       > Warning: Problem : HTTP error. Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:05 --:--:--     0
       > curl: (22) The requested URL returned error: 503
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/rfz80iz398xvmnvgbvc16wv8p8rkan72-source.drv'.
error: 1 dependencies of derivation '/nix/store/z1sryi7wgf5jj97mr4gxzpd4rbsdil0k-helvetica-neue-lt-std.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nqaj4xiixmy45i8d133marjf0igzvhp7-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b1dh31wajgxg8qlyrmfrdcz6vm9ia0md-home-manager-generation.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.18, NixOS, 25.05 (Warbler), 25.05.20250313.6607cf7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/etc/nix/path/nixpkgs`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/414512
