From: "mdonoughe" <mdonoughe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: not an ELF binary
Date: Wed, 09 Apr 2025 03:54:02 +0000
Message-ID: <397271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397271
X-GitHub-Login: mdonoughe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

#28486 is back, but this time it applies to both x86 and x64? I am unable to run any EXE files using the Wine 10 package.

### Steps to reproduce

1. Install `pkgs.wineWowPackages.stableFull` from nixpkgs unstable
2. Run `notepad`

Wine comes with both 32 and 64 bit notepad.exe files and I can't run either. I can't even run `wine does_not_exist.exe` or `wine64 does_not_exist.exe` because it fails to initialize before it tries to load the exe.

### Expected behaviour

Wine's notepad clone should open

### Screenshots

```
❯ notepad 
/nix/store/p4vzjrx75x5gcrixixdd7rdh87vima3a-wine-wow-10.0/bin/wine: not an ELF binary... don't know how to load it
```

### Relevant log output

```console

```

### Additional context

The solution last time was to set WINELOADER, but WINELOADER is still set in the wrappers and it isn't used. It looks like the new version of wine does not read WINELOADER to determine the path to the loader anymore.

Recompiling with gstreamerSupport disabled avoids the problem... as long as you don't need gstreamer.

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.74, NixOS, 24.11 (Vicuna), 24.11.715908.7105ae395770`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-hardware, nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Notify maintainers

@avnik @7c6f434c @bendlas @jmc-figueira @reckenrode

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
GitHub: https://github.com/NixOS/nixpkgs/issues/397271
