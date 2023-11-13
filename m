From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `<pkg>.overridePythonAttrs` doesn't work together with `<pkg>.overrideAttrs`
Date: Mon, 13 Nov 2023 20:26:39 +0000
Message-ID: <267293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267293
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Python packages supports `<pkg>.overrideAttrs` as stated in [the comment block of `makeOverridablePythonPackage`](https://github.com/NixOS/nixpkgs/blob/33d12e5f0bcc61d8e12d07fd73ad981f0d42ab59/pkgs/development/interpreters/python/python-packages-base.nix#L15) inside `pkgs/development/interpreters/python/python-packages-base.nix`. However, `makeOverridablePythonPackage` doesn't update the `overrideAttrs` attribute. Applying `<pkg>.overridePythonAttrs` after `<pkg>.overrideAttrs` causes the effect of `<pkg>.overrideAttrs` to get lost.

### Steps To Reproduce
Steps to reproduce the behavior:
```nix
((pkgs.python3Packages.six.overrideAttrs { ans = 42; }).overridePythonAttrs { }).ans
# => error: attribute 'ans' missingans
```
### Expected behavior

`<pkg>.overrideAttrs` can be used together with `<pkg>.overridePythonAttrs` in arbitrary orders.
```nix
((pkgs.python3Packages.six.overrideAttrs { ans = 42; }).overridePythonAttrs { }).ans
# => 42
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@FRidh

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.20231007.5a237ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.2`
 - nixpkgs: `/nix/store/3fdrwsy2yi8rwxqylpd6vi2asraxq1nv-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267293
