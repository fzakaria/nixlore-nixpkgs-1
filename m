From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop: not built for darwin on Hydra
Date: Fri, 04 Apr 2025 02:27:28 +0000
Message-ID: <395910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395910
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

AFAIU this is happening since ea1779a2aed6740d0d6673a393464784723af62b was merged. Maybe related to the fact that hydraPlatforms are listing linux only in `pkgs/development/tools/electron/common.nix`:

```
    hydraPlatforms =
      lib.optionals (!(hasInfix "alpha" info.version) && !(hasInfix "beta" info.version))
        [
          "aarch64-linux"
          "x86_64-linux"
        ];
```

(Not sure though; the file also lists platforms = linux but I definitely can build the package for darwin locally.) 

### Steps to reproduce

```
$ hydra-check  element-desktop --arch aarch64-linux
Build Status for element-desktop.aarch64-linux on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/element-desktop.aarch64-linux
✔  element-desktop-1.11.96  2025-04-03  https://hydra.nixos.org/build/293978719
✔  element-desktop-1.11.96  2025-04-01  https://hydra.nixos.org/build/293820579
✔  element-desktop-1.11.96  2025-03-31  https://hydra.nixos.org/build/293792327
✔  element-desktop-1.11.95  2025-03-29  https://hydra.nixos.org/build/293701896
✔  element-desktop-1.11.95  2025-03-25  https://hydra.nixos.org/build/293604018
✔  element-desktop-1.11.95  2025-03-23  https://hydra.nixos.org/build/293145046
✔  element-desktop-1.11.95  2025-03-21  https://hydra.nixos.org/build/292919666
✔  element-desktop-1.11.95  2025-03-15  https://hydra.nixos.org/build/292712830
✔  element-desktop-1.11.95  2025-03-13  https://hydra.nixos.org/build/292427974
✔  element-desktop-1.11.91  2025-03-13  https://hydra.nixos.org/build/292424187
```

```
$ hydra-check  element-desktop --arch aarch64-darwin
Build Status for element-desktop.aarch64-darwin on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/element-desktop.aarch64-darwin
✔              element-desktop-1.11.43  2023-09-28  https://hydra.nixos.org/build/236511928
✔              element-desktop-1.11.43  2023-09-26  https://hydra.nixos.org/build/236308140
✔              element-desktop-1.11.43  2023-09-16  https://hydra.nixos.org/build/235585910
✔              element-desktop-1.11.42  2023-09-15  https://hydra.nixos.org/build/235430817
⏹ (Cancelled)  element-desktop-1.11.40  2023-09-15  https://hydra.nixos.org/build/235408851
✔              element-desktop-1.11.40  2023-09-13  https://hydra.nixos.org/build/234972993
✔              element-desktop-1.11.40  2023-09-06  https://hydra.nixos.org/build/234266185
✔              element-desktop-1.11.40  2023-09-01  https://hydra.nixos.org/build/233684740
✔              element-desktop-1.11.40  2023-09-01  https://hydra.nixos.org/build/233597680
✔              element-desktop-1.11.38  2023-08-30  https://hydra.nixos.org/build/233390521
```

### Expected behaviour

hydra caches builds for the derivation on darwin too.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
- system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/wzhdvy8pvcrfc1flrnhrbrpyb0q38pp8-source`
```

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395910
