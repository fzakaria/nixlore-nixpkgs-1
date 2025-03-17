From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: exactaudiocopy
Date: Mon, 17 Mar 2025 13:19:16 +0000
Message-ID: <390665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390665
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

- nix-shell -p exactaudiocopy

### Can Hydra reproduce this build failure?

Hydro doesn't build this package

### Link to Hydra build job

no build

### Relevant log output

```console
these 5 derivations will be built:
  /nix/store/4bq39j15jmwrdidm51910hqasw30ck0z-cygwin1-20220301.dll.xz.drv
  /nix/store/qq26s3z8i6dlfnb9pwj7k61s4jymabgj-patched_eac-1.6.0.drv
  /nix/store/mpw958qjj1sacaj4q679kbsymvjlgh6r-exact-audio-copy.drv
  /nix/store/ni8k8lin3k9d6wrva1sf00vla3iwman2-exact-audio-copy.desktop.drv
  /nix/store/3zib450y6v0ymyy0d3lsjr9wyzjzh8dk-exact-audio-copy-1.6.0.drv
building '/nix/store/4bq39j15jmwrdidm51910hqasw30ck0z-cygwin1-20220301.dll.xz.drv'...

trying https://cygwin.com/snapshots/x86/cygwin1-20220301.dll.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 seconds. 3 retries
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retries
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download cygwin1-20220301.dll.xz from any mirror
error: builder for '/nix/store/4bq39j15jmwrdidm51910hqasw30ck0z-cygwin1-20220301.dll.xz.drv' failed with exit code 1;
       last 19 log lines:
       >
       > trying https://cygwin.com/snapshots/x86/cygwin1-20220301.dll.xz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 seconds. 3 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download cygwin1-20220301.dll.xz from any mirror
       For full logs, run 'nix log /nix/store/4bq39j15jmwrdidm51910hqasw30ck0z-cygwin1-20220301.dll.xz.drv'.
error: 1 dependencies of derivation '/nix/store/qq26s3z8i6dlfnb9pwj7k61s4jymabgj-patched_eac-1.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ni8k8lin3k9d6wrva1sf00vla3iwman2-exact-audio-copy.desktop.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3zib450y6v0ymyy0d3lsjr9wyzjzh8dk-exact-audio-copy-1.6.0.drv' failed to build
```

### Additional context

Cygwin mirror is not reachable anymore, I wasn't able to find the correct URL on a first look

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250315.c80f6a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source`



### Notify maintainers

@brendanreis 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390665
