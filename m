From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `julia.withPackages` fails to build environment
Date: Thu, 28 Dec 2023 21:01:41 +0000
Message-ID: <277410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277410
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying out the new Julia framework, but the following command fails
```julia
$ nix shell --impure --expr 'with builtins.getFlake "nixpkgs"; with legacyPackages.x86_64-linux; julia.withPackages [ "Plots" "DifferentialEquations" ]'
error: builder for '/nix/store/y5y63m7whs5pxzqcigm6nj0iz9lx0akp-applegpu.drv' failed with exit code 1;
       last 3 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/cp5zsbi316a2229cwkj3cdz7hs1ra1fb-0e3a4a2d471b489026684f506c83386581ddb112
       > do not know how to unpack source archive /nix/store/cp5zsbi316a2229cwkj3cdz7hs1ra1fb-0e3a4a2d471b489026684f506c83386581ddb112
       For full logs, run 'nix log /nix/store/y5y63m7whs5pxzqcigm6nj0iz9lx0akp-applegpu.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-FFMPEG.drv-0/lib': Directory not empty
error: 1 dependencies of derivation '/nix/store/bhfviyc86iwp18cdg98503dzk1j6y1b4-Overrides.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4nl70bzn0a4jn2jifpr27m2sjk6bbs05-julia-1.9.4-env.drv' failed to build
```
Am I doing it wrong?

If I only ask for the "Plots" package it works.

### Notify maintainers

@thomasjm @NickCao

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.2217.d02d818f22c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(beffa): `""`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277410
