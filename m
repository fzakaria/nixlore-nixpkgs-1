From: "Yolsh" <Yolsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.simpleeval: simpleeval appears to require hatch but then the derivation fails
Date: Thu, 06 Mar 2025 10:34:07 +0000
Message-ID: <387560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387560
X-GitHub-Login: Yolsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I'm using an overload I found for the ulauncher package to include other python libs in the build process for extensions but when building simpleeval (for the calculate anything extension) I get the error below.
This is my nix overload:
```
{pkgs, ...}: {
  # Ulauncher plugins dependecies installation via overlay
  nixpkgs = {
    overlays = [
      (self: super:{
        ulauncher = super.ulauncher.overrideAttrs (old: rec {
          propagatedBuildInputs = with super; [
            old.propagatedBuildInputs
            python3Packages.pytz
            python3Packages.pint
            hatch
            python3Packages.simpleeval
          ];
        });
      })
    ];
  };

  # Ulauncher package
  environment.systemPackages = with pkgs; [
    ulauncher
  ];
}
```

Any help would be much appreciated 👍👍

### Steps to reproduce

Use the override above

### Expected behaviour

the package builds and works properly

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/kfbkdv7zbzs8mjksp58dy4c3nzdhz1y7-python3.12-simpleeval-1.0.3.drv' failed with exit code 1;
       last 25 log lines:
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/a0534lmh9rk0yk3swsfg0bhcdvc43myy-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/test_simpleeval.py"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       >
       > Traceback (most recent call last):
       >   File "/nix/store/qjlm02ygx17jkx65bn7p51n2wif657vi-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
       >     raise BackendUnavailable(
       > pyproject_hooks._impl.BackendUnavailable: Cannot import 'hatchling.build'
       >
       > ERROR Backend 'hatchling.build' is not available.
       For full logs, run 'nix log /nix/store/kfbkdv7zbzs8mjksp58dy4c3nzdhz1y7-python3.12-simpleeval-1.0.3.drv'.
error: 1 dependencies of derivation '/nix/store/h7zxya51x1v4c3q1qgazsig0y5aa97x3-ulauncher-5.15.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bjzcf973zyhkrbgjk3yyvf4x6rjyvrpb-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d4i82m27njnz2md70sp6fi90vfl0zkhn-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zyv7m53xgf4qshq0fildnhz2y2r3vxs2-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vpmh6ili0yxs6r6kb6qrayjarnnjr9fg-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6jzcfvr02rs936qzi8213pqmzq5i7vp7-ulauncher-5.15.7-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/33ymjy3wqfrfcfgqpb2xpnvxq1l1vmjm-ulauncher-5.15.7_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m5minmlxyksxhgq4gp93v67bw0zjinr7-nixos-system-YolshComputer-25.05.20250226.5135c59.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.16, NixOS, 25.05 (Warbler), 25.05.20250226.5135c59`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/vdyq3cl640n39sclkc8br4xgd09fdj2w-source`



### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387560
