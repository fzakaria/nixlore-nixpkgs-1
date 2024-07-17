From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flexget: not building on pyhton3.12 / fixate at python 3.11
Date: Wed, 17 Jul 2024 12:48:59 +0000
Message-ID: <327906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327906
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Flexget is not building on python3.12 on NixOS Unstable  since nose 1.3.7 does not run on python 3.12

```
       … while evaluating attribute 'propagatedBuildInputs' of derivation 'flexget-3.11.39'

         at /nix/store/17yva4wrhsh8i272jpswrkjgg7nj87wn-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:388:7:

          387|       depsHostHostPropagated      = elemAt (elemAt propagatedDependencies 1) 0;
          388|       propagatedBuildInputs       = elemAt (elemAt propagatedDependencies 1) 1;
             |       ^
          389|       depsTargetTargetPropagated  = elemAt (elemAt propagatedDependencies 2) 0;

       … while evaluating derivation 'python3.12-flask-restful-0.3.10'
         whose name attribute is located at /nix/store/17yva4wrhsh8i272jpswrkjgg7nj87wn-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'python3.12-flask-restful-0.3.10'

         at /nix/store/17yva4wrhsh8i272jpswrkjgg7nj87wn-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:378:7:

          377|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          378|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          379|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       error: nose-1.3.7 not supported for interpreter python3.12
```

According to flexget website only pything versions 3.7 to 3.11 are supported:

https://flexget.com/Includes/FlexgetCurrentPythonRequirements

### Steps To Reproduce
Steps to reproduce the behavior:
1. Switch to nixos unstable
2. try to install flex

### Expected behavior
A clear and concise description of what you expected to happen.

### Notify maintainers
@pbsds 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11pre646099.00d80d13810d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327906
