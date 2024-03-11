From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkDerivation's `finalAttrs.doCheck` is incorrect when cross compiling
Date: Mon, 11 Mar 2024 01:29:45 +0000
Message-ID: <294890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294890
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`stdenv.mkDerivation` optionally takes a fixed-point function to replace the `mkDerivation rec { }` pattern. `mkDerivation` also has [some logic](https://github.com/NixOS/nixpkgs/blob/6ae71359c4ddd67dcea3edd4bc7b1c437aa1e7f3/pkgs/stdenv/generic/make-derivation.nix#L219) to automatically set `doCheck` based on the host and build platforms. 

When cross compiling, if `doCheck = true;` in `mkDerivation`'s arguments, then `finalAttrs.doCheck` will also be true, **but `doCheck` will be passed to the builder as false**, and the actual, resultant attrset returned by `mkDerivation` will *also* have `doCheck` set to false.

Looking at the snippet with that logic, this behavior might happen with some of the other cross-dependent arguments, but this one is the easiest to test.

### Steps To Reproduce

This behavior can be trivially reproduced with the following derivation:

```nix
{
  lib,
  stdenv,
}: stdenv.mkDerivation (finalAttrs: {
  name = "mkderivation-fixedpoint-lies";

  doCheck = true;

  phases = [ "installPhase" ];

  installPhase = ''
    # Outputs `declare -x doCheck=""`, indicating that doCheck is set to an
    # empty string, the string-coerced version of `false`.
    declare -p doCheck | tee -a $out
    # Outputs `finalAttrs.doCheck: true`.
    echo "finalAttrs.doCheck: ${lib.boolToString finalAttrs.doCheck}" | tee -a $out
  '';
})
```

This snippet outputs the value of `doCheck` three times: through `finalAttrs`, outside the derivation definition entirely, and inside the builder. The latter two are *false*, but the former is *true*.

#### Steps to reproduce the behavior:

A fully self-contained reproduction can be run with the following steps:
1. run the command `nix build -L 'git+https://gist.github.com/Qyriad/1a09690c0e64c64558d69d3a2adfb265'`
2. Observe the resultant build output:

```
trace: package.doCheck from outside: false
this derivation will be built:
  /nix/store/1xh101a664ih3bngmywp09b5rrzi5fy7-mkderivation-fixedpoint-lies-armv7l-unknown-linux-gnueabihf.drv
building '/nix/store/1xh101a664ih3bngmywp09b5rrzi5fy7-mkderivation-fixedpoint-lies-armv7l-unknown-linux-gnueabihf.drv'...
mkderivation-fixedpoint-lies-armv7l-unknown-linux-gnueabihf> Running phase: installPhase
mkderivation-fixedpoint-lies-armv7l-unknown-linux-gnueabihf> declare -x doCheck=""
mkderivation-fixedpoint-lies-armv7l-unknown-linux-gnueabihf> finalAttrs.doCheck: true
```

The trailing two lines of that output will also be written to the output as the `result` symlink.

### Expected behavior

The fixed point version of `mkDerivation` should provide correct values for the final derivation's attributes.

### Notify maintainers

cc @Artturin @roberth @Ericson2314 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.19, NixOS, 24.05 (Uakari), 24.05.20240306.9df3e30`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/gig8j85kj7ybjy3ksn6k3aich8j2k59y-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294890
