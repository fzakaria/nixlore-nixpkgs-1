From: "Asqiir" <Asqiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: SteamVR setup script fails silently. Cause: hardcoded shebang
Date: Tue, 14 Jan 2025 19:30:50 +0000
Message-ID: <373819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373819
X-GitHub-Login: Asqiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I installed steam on my nixos machine.

I installed steamVR in there. This downloaded a setup script. On first startup, it tries to run that setup script.

The setup script fails silently. There is no further attempt to run it.
It is the script at `~/.local/share/Steam/steamapps/common/SteamVR/bin/vrsetup.sh` and all further scripts that it calls.

# Proposed fix
Either (1) changing the shebang in all files (how?), or (2) adding a symlink in `/bin/bash` to some bash executable or (3) putting steam in some environment where it believes that `/bin` is somewhere else.


### Steps to reproduce

1. Install steam (see steam nixos docs page)
2. In Steam, install SteamVR. (I attempted multiple things, including installing monado or not doing so. This doesn't seem to change anything.)
3. Connect VR headset (Oculus CV1 in my case).
4. Start SteamVR for the first time. There is a dialogue asking for elevated privileges. You click yes. Nothing happens.
5. On any further startup, there is no such dialogue. The headset is not found.

### Expected behaviour

Being able to use SteamVR.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Using Monado/OpenComposite etc doesn't help as SteamVR then gets into a NotYetImplementedError.

Seems to be different than #352304; they get their headset connected.

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/m1p78gqlc0pw3sdbz3rdhklzm0g26g96-stdenv-linux
copying path '/nix/store/m1p78gqlc0pw3sdbz3rdhklzm0g26g96-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241217.d3c42f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/blitter/.config/nix/nix.conf:/nix/store/qd1p658xdl2wl6hqk01n6gcphhka8snr-plasma-workspace-6.2.4/etc/xdg/nix/nix.conf:/nix/store/7zl907185jz528xzmifaarnqkyrkdx13-kglobalacceld-6.2.4/etc/xdg/nix/nix.conf:/nix/store/m3jp6qy9asm38m8l5cnryck7c5akfivw-baloo-6.8.0/etc/xdg/nix/nix.conf:/home/blitter/.config/kdedefaults/nix/nix.conf:/nix/store/qd1p658xdl2wl6hqk01n6gcphhka8snr-plasma-workspace-6.2.4/etc/xdg/nix/nix.conf:/nix/store/7zl907185jz528xzmifaarnqkyrkdx13-kglobalacceld-6.2.4/etc/xdg/nix/nix.conf:/nix/store/m3jp6qy9asm38m8l5cnryck7c5akfivw-baloo-6.8.0/etc/xdg/nix/nix.conf:/nix/store/qd1p658xdl2wl6hqk01n6gcphhka8snr-plasma-workspace-6.2.4/etc/xdg/nix/nix.conf:/nix/store/7zl907185jz528xzmifaarnqkyrkdx13-kglobalacceld-6.2.4/etc/xdg/nix/nix.conf:/nix/store/m3jp6qy9asm38m8l5cnryck7c5akfivw-baloo-6.8.0/etc/xdg/nix/nix.conf:/home/blitter/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/blitter/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/blitter/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/blitter/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lnh38a7m469sjrypbxjsl12czh0d98mg-lix-2.91.1/share`
 - nixpkgs: `/nix/store/6zgbbqlr7nnfxpzkyj7fsl4fpg89jbw0-source`
```

### Notify maintainers

@Atemu 
@K900 
@mkg20001 
@jagajaga 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/373819
