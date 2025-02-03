From: "spagy" <spagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm: gsettings-schemas not added to XDG_DATA_DIRS
Date: Mon, 03 Feb 2025 22:02:30 +0000
Message-ID: <379193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379193
X-GitHub-Login: spagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The gdm package includes a gsettings-schemas directory containing the compiled schemas for GDM. Unlike many other GNOME packages, the directory isn't included in the `XDG_DATA_DIRS`. This means that certain applications don't see the GDM schemas.

### Steps to reproduce

Install GDM using `services.xserver.displayManager.gdm.enable = true;`

1. Run `gsettings list-schemas`
2. See that `org.gnome.login-screen` isn't included
3. Run `XDG_DATA_DIRS=/nix/store/<hash>-gdm-47.0/share/gsettings-schemas/gdm-47.0 gsettings list-schemas`
4. See that `org.gnome.login-screen` is included in the list

### Expected behaviour

gsettings should be able to so GDM's schemas

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

It looks like `pkgs/by-name/gl/glib/setup-hook.sh` is meant to handle this, but I'm not sure what normally would invoke this, or if it is being invoked why it isn't having any effect.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.20250126.4e96537`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/50yickar04m51aqnc43gxf45g2i0n3k9-source`
```
### Notify maintainers

@bobby285271 @hedning @jtojnar @dasj19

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
GitHub: https://github.com/NixOS/nixpkgs/issues/379193
