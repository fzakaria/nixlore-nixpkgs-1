From: "ALEX11BR" <ALEX11BR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mate-settings-daemon: schemas not taken into consideration by GSettings - its folder doesn't appear in $XDG_DATA_DIRS
Date: Wed, 19 Feb 2025 06:44:32 +0000
Message-ID: <383262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383262
X-GitHub-Login: ALEX11BR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The GSettings schemas provided by `mate-settings-daemon` don't seem to be taken into consideration by GSettings at all.

(Turns out, `mate-settings-daemon`'s folder doesn't appear in $XDG_DATA_DIRS)

### Steps to reproduce

1. Install mate desktop environment (e.g. `services.xserver.desktopManager.mate.enable = true;` in `/etc/nixos/configuration.nix`)
2. Run `gsettings list-schemas`
    - Among the many schemas, the ones provided by `mate-settings-daemon` don't show up (e.g. `org.mate.org.mate.peripherals-mouse`).

3. Run `echo $XDG_DATA_DIRS | grep mate-settings-daemon`
    - No output is produced

### Expected behaviour

The output of `gsettings list-schemas` should have e.g. a `org.mate.org.mate.peripherals-mouse` line.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

In my case at least, `$XDG_DATA_DIRS` doesn't have any entry related to `mate-settings-daemon`, even though this package has some stuff in its `share` directory that makes it warrant inclusion in `$XDG_DATA_DIRS` e.g. the aforementioned GSettings schemas.

I discovered this issue while doing some tests after some work on my application ThemeChanger (as illustrated in ALEX11BR/ThemeChanger#8). It's worth noting that on Linux Mint 22 Mate and Fedora 41 Mate the application worked properly, while on NixOS it crashed with:
```
(.themechanger-wrapped:6734): GLib-GIO-ERROR **: 06:19:23.347: Settings schema 'org.mate.peripherals-mouse' is not installed
Trace/breakpoint trap (core dumped)
```

After some digging I found out it had to do with this lack of GSettings schemas.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05beta754461.d74a2335ac9c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@bobby285271 @johannesloetzsch @romildo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/383262
