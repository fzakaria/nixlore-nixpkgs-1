From: "orowith2os" <orowith2os@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mutter: unable to override gsettings-desktop-schemas with modified headers
Date: Mon, 24 Feb 2025 08:54:16 +0000
Message-ID: <384705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384705
X-GitHub-Login: orowith2os
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I'm building a patched gsettings-desktop-schemas that also contains a modified `gdesktop-enums.h`. Mutter can't find that, despite overriding buildInputs (and everything I'm seeing confirms that, when modifying buildInputs, it is using the patched package).

The only way I can get it working is if I build gsettings-desktop-schemas system-wide, which causes a rebuild for *everything* (including webkit, which takes up the majority of the build time). This isn't ideal.

### Steps to reproduce

```
{
  pkgs,
  lib,
  ...
}: let
  patched-schemas = pkgs.gsettings-desktop-schemas.overrideAttrs (oldAttrs: {
    patches =
      (oldAttrs.patches or [])
      ++ [
            (pkgs.fetchpatch {
              url = "https://gitlab.gnome.org/GNOME/gsettings-desktop-schemas/-/merge_requests/99/diffs.patch?diff_id=1344271";
              sha256 = "3sk6lSWHpmrwWYWROcYEquitU2cwylJsEHnhwwtYk+Q=";
            })
      ];
  });
in {
  nixpkgs.overlays = [
    (final: prev: {
      mutter = prev.mutter.overrideAttrs (oldAttrs: {
        patches =
          (oldAttrs.patches or [])
          ++ [
            (pkgs.fetchpatch {
              url = "https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/4296/diffs.patch?diff_id=1344087";
              sha256 = "XD5FOcT99yoc4Svrm2z1RxyccMAkPJOAHBltuLUyWOs=";
            })
          ];
        buildInputs = lib.lists.forEach oldAttrs.buildInputs (input:
          if input == prev.gsettings-desktop-schemas
          then patched-schemas
          else input);
      });
    })
  ];
}
```

### Expected behaviour

Mutter would build successfully.

### Screenshots

_No response_

### Relevant log output

```console
> ../src/backends/x11/meta-input-settings-x11.c: In function 'set_device_accel_profile':
       > ../src/backends/x11/meta-input-settings-x11.c:543:10: error: 'G_DESKTOP_POINTER_ACCEL_PROFILE_CUSTOM' undeclared (first use in this function); did you mean 'G_DESKTOP_POINTER_ACCEL_PROFILE_FLAT'?
```

### Additional context

Here's how I'm achieving this right now, but it rebuilds the entire system from source:

https://gitlab.com/OroWith2Os/flake/-/commit/4661e212ac96d546d0cf14f8fc8f11564f07f94f

### System metadata

```
❯ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05.20250213.2ff53fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/brjzz8wv5k09bq0yrvhc1j4hd8677k21-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/384705
