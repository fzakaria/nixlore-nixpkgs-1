From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: podman (df74ebcabb0252fa5e0a8a5d803d1e9d042ad3fb caused infinite recursion)
Date: Sat, 03 Aug 2024 16:01:29 +0000
Message-ID: <332019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332019
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build fails for nixpkgs/master with virtualisation.podman.enable = true;

### Build log

```
       … while calling anonymous lambda

         at /nix/store/a6sgyjg081yl4d41m84a4wkm4gjcgsl1-source/lib/modules.nix:254:72:

          253|           # For definitions that have an associated option
          254|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          255|

       error: infinite recursion encountered

       at /nix/store/a6sgyjg081yl4d41m84a4wkm4gjcgsl1-source/lib/modules.nix:821:9:

          820|     in warnDeprecation opt //
          821|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          822|         inherit (res.defsFinal') highestPrio;

```
### Additional context

if I remove this line - everything is fine (except no podman)
and everything is fine with previous commit https://github.com/NixOS/nixpkgs/commit/481ded33e586e07345cc5981e34c6dccdee31440

### Notify maintainers

@saschagrunert @vdemeester @SuperSandro2000 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.2, NixOS, 24.11 (Vicuna), 24.11.20240803.ff7af03`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/vnq23ig3sxh79kimp7f8q2cjd1c2xv9s-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332019
