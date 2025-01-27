From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: trackma-qt
Date: Mon, 27 Jan 2025 05:04:05 +0000
Message-ID: <377206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377206
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Add trackma-qt to package list.
2. Update flake for latest nixpkgs update.
3. `nixos-rebuild switch`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/v47n79xqd6yyw5vnm6zamc6gd1phzywm-trackma-0.8.6.drv' failed with exit code 1;
       last 25 log lines:
       > install: creating directory '/nix/store/fpw608lrb073h88ykprsgwl7jl23aff5-trackma-0.8.6/share/pixmaps'
       > '/nix/store/0c7qam8inbq0pnysyrq9mw33jqbd9w6z-source/trackma/data/icon.png' -> '/nix/store/fpw608lrb073h88ykprsgwl7jl23aff5-trackma-0.8.6/share/pixmaps/trackma.png'
       > Copying '/nix/store/nnbw9ld71icg13m0i38lvj3fyv2azmdy-trackma-qt.desktop/share/applications/trackma-qt.desktop' into '/nix/store/fpw608lrb073h88ykprsgwl7jl23aff5-trackma-0.8.6/share/applications'
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: qtOwnPathsHook
       > Running phase: fixupPhase
       >
       > Builder called die: Cannot wrap '/nix/store/fpw608lrb073h88ykprsgwl7jl23aff5-trackma-0.8.6/bin/trackma-qt' because it is not an executable file
       > Backtrace:
       > 10 assertExecutable /nix/store/nlbzmpa9h4cmqi4y0926sy7w1l8phgnm-make-binary-wrapper-hook/nix-support/setup-hook
       > 64 wrapProgramBinary /nix/store/nlbzmpa9h4cmqi4y0926sy7w1l8phgnm-make-binary-wrapper-hook/nix-support/setup-hook
       > 59 wrapProgram /nix/store/nlbzmpa9h4cmqi4y0926sy7w1l8phgnm-make-binary-wrapper-hook/nix-support/setup-hook
       > 49 wrapQtApp /nix/store/z3b14lpn8swcgj1mpawrd84r7wcbal5r-wrap-qt5-apps-hook/nix-support/setup-hook
       > 227 _callImplicitHook /nix/store/acjcsq0iim1lg14f8jvka05dhhz70c2c-stdenv-linux/setup
       > 244 _eval /nix/store/acjcsq0iim1lg14f8jvka05dhhz70c2c-stdenv-linux/setup
       > 183 runHook /nix/store/acjcsq0iim1lg14f8jvka05dhhz70c2c-stdenv-linux/setup
       > 1579 fixupPhase /nix/store/acjcsq0iim1lg14f8jvka05dhhz70c2c-stdenv-linux/setup
       > 1725 runPhase /nix/store/acjcsq0iim1lg14f8jvka05dhhz70c2c-stdenv-linux/setup
       > 1766 genericBuild /nix/store/acjcsq0iim1lg14f8jvka05dhhz70c2c-stdenv-linux/setup
       > 1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
       > 3 main /nix/store/vj1c3wf9c11a0qs6p3ymfvrnsdgsdcbq-source-stdenv.sh
       >
       For full logs, run 'nix log /nix/store/v47n79xqd6yyw5vnm6zamc6gd1phzywm-trackma-0.8.6.drv'.
error: 1 dependencies of derivation '/nix/store/ygq7ycmrxpinwqhl68srach2mhrdmqbl-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p8hgir5x00l3zq7ccw2lr1bdf8k5bmsd-nixos-system-nixos-desktop-25.05.20250126.852ff1d.drv' failed to build
```

### Additional context

Hydra only shows results for `release-24.11` when I searched for it as described so I'm not sure if it's building correctly for 25.05.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250126.852ff1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/wshnc0kqk1qz7iffb1yqri8a5cy6v7w5-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/377206
