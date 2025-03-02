From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xdg: portals fail to launch on wayland sessions
Date: Sun, 02 Mar 2025 10:09:34 +0000
Message-ID: <386341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386341
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

NixOS fails to launch the required (or configured) portals when using River window manager is enabled; Error (for gtk portal) seems to be `cannot open display`

Portals seem to launch fine if using Niri (probably because it handles everything on its own instead of relying on the OS)

I suppose this could be fixed if we had a DBUS env update for Wayland (like we do for [services.xserver.updateDbusEnvironment](https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=dbus+update) )

Similar Issue (kind of I assume?): #169143

### Steps to reproduce

1. enable either SDDM/GDM (LightDM doesn't seem to launch any wayland sessions)
2. enable river: [programs.river.enable](https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=river)
3. login to the session
4. check the status of the portals: `systemctl status --user xdg-desktop-portal-gtk`, `systemctl status --user xdg-desktop-portal-wlr`, `systemctl status --user xdg-desktop-portal`

### Expected behaviour

Portals should launch successfully given that river supports XWayland

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.80, NixOS, 24.11 (Vicuna), 24.11.715026.b27ba4eb322d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/386341
