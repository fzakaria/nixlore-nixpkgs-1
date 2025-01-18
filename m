From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xonsh: adding custom patches causes collision
Date: Sat, 18 Jan 2025 16:22:13 +0000
Message-ID: <374841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374841
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I am trying to build xonsh for use with a custom patch made to allow XONSH_CONFIG_DIR to be configured, it builds successfully but fails to install because of 2 colliding xompletions.

I tried using the `extraPackages` override and using `python3.withPackages` and both of them land in the same pit.

### Steps to reproduce

1. Write a patch for xonsh
2. Add it to
```
xonsh.overrideAttrs (finalAttrs: {
  patches = (finalAttrs.patches or []) ++ [
    ./0001-my-patch.patch
  ];
})
```
3. Build the package

### Expected behaviour

Should get a successfully built package with the patch applied and no collisions

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/kqnawy5x8sb1r5b4iwfsik3kky9l5zcc-python3-3.12.8-env.drv' failed with exit code 255;
       last 1 log lines:
       > error: collision between `/nix/store/9iichd9m0r2746zjhvk9nah48c1i9hlv-python3.12-xonsh-0.19.0/lib/python3.12/site-packages/xompletions/__pycache__/_xonsh.cpython-312.opt-1.pyc' and `/nix/store/vf39d3kjzks5mwrm4ni5k8n2j8xvpz8x-python3.12-xonsh-0.19.0/lib/python3.12/site-packages/xompletions/__pycache__/_xonsh.cpython-312.opt-1.pyc'
       For full logs, run 'nix log /nix/store/kqnawy5x8sb1r5b4iwfsik3kky9l5zcc-python3-3.12.8-env.drv'.
error: 1 dependencies of derivation '/nix/store/ry8r1zi09vdcq6j3li6wvjxl3f4cazd5-xonsh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/75l6sxx9m732h16i71nb5v5kyy2cbkhk-etc-shells.drv' failed to build
error: 1 dependencies of derivation '/nix/store/skm04zqqh2m5mfld6jrxhn4k7xw58prx-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mf4l9nc1gdkbpb1rg1x31zy8pizy0wdd-nixos-system-python-25.05.20250114.eb62e6a.drv' failed to build
```

### Additional context

Both of these builds were done as in a nixpkgs overlay I had created for my dotfiles.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 25.05 (Warbler), 25.05.20250114.eb62e6a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/xb4yfxa32hsjpincdgjv7xdq9kyys8l9-source`

### Notify maintainers

@SamLukeYes 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/374841
