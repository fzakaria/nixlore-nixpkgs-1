From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire: many rtkit warnings
Date: Fri, 14 Feb 2025 15:36:55 +0000
Message-ID: <382076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382076
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When pipewire starts, it emits many warnings about RTKit.

These warnings did not occur when pulseaudio was the default because [enabling Pulseaudio turns on rtkit](https://github.com/NixOS/nixpkgs/blob/cc6f31e5b8e0b01b868de9c595c44bdbead63bda/nixos/modules/services/audio/pulseaudio.nix#L254).

### Steps to reproduce

Set services.misc.graphical-desktop.enable, e.g. by setting services.xserver.enable. I assume just setting services.pipewire.enable will also do it.

### Expected behaviour

no warnings

### Screenshots

_No response_

### Relevant log output

```console
Feb 14 09:37:44 slab wireplumber[5189]: mod.rt: RTKit error: org.freedesktop.DBus.Error.ServiceUnknown
Feb 14 09:37:44 slab wireplumber[5189]: mod.rt: RTKit does not give us MaxRealtimePriority, using 1
Feb 14 09:37:44 slab wireplumber[5189]: mod.rt: RTKit error: org.freedesktop.DBus.Error.ServiceUnknown
Feb 14 09:37:44 slab wireplumber[5189]: mod.rt: RTKit does not give us MinNiceLevel, using 0
Feb 14 09:37:44 slab wireplumber[5189]: mod.rt: RTKit error: org.freedesktop.DBus.Error.ServiceUnknown
Feb 14 09:37:44 slab wireplumber[5189]: mod.rt: RTKit does not give us RTTimeUSecMax, using -1
Feb 14 09:37:44 slab pipewire-pulse[5188]: mod.rt: RTKit error: org.freedesktop.DBus.Error.ServiceUnknown
Feb 14 09:37:44 slab pipewire-pulse[5188]: mod.rt: RTKit does not give us MaxRealtimePriority, using 1
Feb 14 09:37:44 slab pipewire[5187]: mod.rt: RTKit error: org.freedesktop.DBus.Error.ServiceUnknown
Feb 14 09:37:44 slab pipewire[5187]: mod.rt: RTKit does not give us MaxRealtimePriority, using 1
Feb 14 09:37:44 slab pipewire-pulse[5188]: mod.rt: RTKit error: org.freedesktop.DBus.Error.ServiceUnknown
Feb 14 09:37:44 slab pipewire-pulse[5188]: mod.rt: RTKit does not give us MinNiceLevel, using 0
Feb 14 09:37:44 slab pipewire[5187]: mod.rt: RTKit error: org.freedesktop.DBus.Error.ServiceUnknown
Feb 14 09:37:44 slab pipewire[5187]: mod.rt: RTKit does not give us MinNiceLevel, using 0
Feb 14 09:37:44 slab pipewire-pulse[5188]: mod.rt: RTKit error: org.freedesktop.DBus.Error.ServiceUnknown
Feb 14 09:37:44 slab pipewire-pulse[5188]: mod.rt: RTKit does not give us RTTimeUSecMax, using -1
Feb 14 09:37:44 slab pipewire[5187]: mod.rt: RTKit error: org.freedesktop.DBus.Error.ServiceUnknown
Feb 14 09:37:44 slab pipewire[5187]: mod.rt: RTKit does not give us RTTimeUSecMax, using -1
```

### Additional context

I suggest that the Pipewire module also set services.rtkit.enable, like the Pulseaudio module does.

Though, I'd also note that there's an upstream bug with rtkit in this setup which may stop it from actually doing the task correctly. https://github.com/heftig/rtkit/issues/32. But probably the solution to that is for someone to fork rtkit as the maintainer is not responding.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.76, NixOS, 24.11 (Vicuna), 24.11.714363.44534bc021b8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@K900 @Kranzes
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
GitHub: https://github.com/NixOS/nixpkgs/issues/382076
