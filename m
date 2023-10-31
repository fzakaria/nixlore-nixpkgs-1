From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us: `version` depends on `system`
Date: Tue, 31 Oct 2023 16:11:44 +0000
Message-ID: <264612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264612
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Derivation fails with uninformative error on unsupported systems.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix build github:NixOS/nixpkgs#zoom-us --system "aarch64-linux"`
2. See `error: Unsupported system: aarch64-linux`

Of course, in this case, it’s pretty clear that the package that doesn’t support the system is `zoom-us`, but in a larger module (like a Home Manager configuration) it’s doesn’t include any information about the package, supported systems, etc.

Also, when trying to debug it, checking `drv.name` fails, since it’s `version` that throws.

### Expected behavior
Generally, when a package is unsupported on the requested system, the failure looks like
```
error: Package ‘chrysalis-0.12.0-binary’ in /nix/store/…-source/pkgs/applications/misc/chrysalis/default.nix:36 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
         package.meta.platforms = [
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.
```
This includes the name of the package, etc.

### Additional context
Adding the `pname`, etc. to the existing error message would be helpful, but I think being able to access `name` is also important. I would recommend `version = versions.${system} or "";` to fix `name` and then let the `meta.platforms` check to report the usual error.

### Notify maintainers

@danbst @tadfisher

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.0.0, macOS 14.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"darwin, home-manager-20.09.tar.gz, nixpkgs-21.11-darwin, unstable"`
 - channels(greg): `"darwin, home-manager-22.05.tar.gz, nixpkgs-22.05-darwin, unstable"`
 - nixpkgs: `/Users/greg/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264612
