From: "Rua" <Rua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish: Files in /etc/fish/functions are not read
Date: Thu, 30 Jan 2025 11:09:28 +0000
Message-ID: <377948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377948
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The normal behaviour for Fish (on other systems) is to read a file `/etc/fish/functions/foo.fish` when calling a function `foo`. But when I place a file there to define a function, it is not read.

This bug is currently blocking #377595 from working properly.

### Steps to reproduce

Define a file `/etc/fish/functions/foo.fish` with contents:
```
function foo
    echo "Hellorld!"
end
```

Then, on the Fish prompt, type `foo`.

### Expected behaviour

`Hellorld!` is printed.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The `$fish_function_path` is supposed to define all the directories that Fish should search for functions. On my NixOS system it includes:
- `/home/rua/.config/fish/functions` (the usual search path for user-specific user-defined functions)
- `/nix/store/baax6xdshr2sx05hfshc0szi86ck3k0z-fish-3.7.1/etc/fish/functions`
- Lots of `vendor_functions.d` locations
- Flatpak-specific locations
- Profile-specific locations:
  - `/home/rua/.nix-profile/etc/fish/functions` and
  - `/home/rua/.local/state/nix/profile/etc/fish/functions`
  - `/nix/profile/etc/fish/functions`
  - `/etc/profiles/per-user/rua/etc/fish/functions`
  - `/nix/var/nix/profiles/default/etc/fish/functions`
- `/run/current-system/sw/etc/fish/functions`
- `/nix/store/baax6xdshr2sx05hfshc0szi86ck3k0z-fish-3.7.1/share/fish/functions` (for functions that are supplied with the package)

I have a feeling that `/nix/store/baax6xdshr2sx05hfshc0szi86ck3k0z-fish-3.7.1/etc/fish/functions` does not belong there, and ought to be `/etc/fish/functions` instead. `/etc` is meant for user-defined configurations, so including it as part of a Nix store output seems contradictory. Note also that the module https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/fish.nix creates the file `/etc/fish/config.fish`, so it is strange that that file is read, but `/etc/fish/functions/*.fish` are not.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.20250126.4e96537`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/50yickar04m51aqnc43gxf45g2i0n3k9-source`


### Notify maintainers

@adamcstephens @cole-h @winterqt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/377948
