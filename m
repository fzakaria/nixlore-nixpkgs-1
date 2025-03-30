From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xdg.portal: Does not stop in reaction to sigterm at reboot
Date: Sun, 30 Mar 2025 20:03:27 +0000
Message-ID: <394718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394718
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When rebooting from within a GNOME session, the machine spends an extra 90 seconds waiting for the `xdg-document-portal` user service to terminate - see logs.

### Steps to reproduce

1. Start GNOME desktop
2. Run the "Restart" application from the application menu
3. Click "Restart" again to restart immediately
4. Wait for the machine to reboot

### Expected behaviour

The `xdg-document-portal` user service should terminate upon receiving SIGTERM

### Relevant log output

```console
Mar 30 21:34:24 sus systemd[3032]: Stopped Docker Application Container Engine (Rootless).
Mar 30 21:34:24 sus systemd[3032]: docker.service: Consumed 43.894s CPU time, 78.5M memory peak.
Mar 30 21:35:52 sus systemd[3032]: xdg-document-portal.service: State 'stop-sigterm' timed out. Killing.
Mar 30 21:35:52 sus systemd[3032]: xdg-document-portal.service: Killing process 3896 (.xdg-document-p) with signal SIGKILL.
Mar 30 21:35:52 sus systemd[3032]: xdg-document-portal.service: Killing process 3917 (fusermount3) with signal SIGKILL.
Mar 30 21:35:52 sus systemd[3032]: xdg-document-portal.service: Killing process 3920 (fuse mainloop) with signal SIGKILL.
Mar 30 21:35:52 sus systemd[3032]: xdg-document-portal.service: Main process exited, code=killed, status=9/KILL
Mar 30 21:35:52 sus systemd[3032]: xdg-document-portal.service: Failed with result 'timeout'.
Mar 30 21:35:52 sus systemd[3032]: Stopped flatpak document portal service.
Mar 30 21:35:52 sus systemd[3032]: Removed slice User Core Session Slice.
```

### Additional context

```
nix-repl> config.xdg.portal.extraPortals

[
«derivation /nix/store/vr23lls7bz2abxb4bwxs2ziinw8063wj-xdg-desktop-portal-gnome-47.3.drv»
«derivation /nix/store/xsdxwb0pg42ni7f649qgh5af0yjadlm9-xdg-desktop-portal-gtk-1.15.3.drv»
  «derivation /nix/store/81c2lasd4x1dxnhl9m2k8wqvxn2hv0zf-gnome-keyring-46.2.drv»
]
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.20, NixOS, 25.05 (Warbler), 25.05.20250327.5e5402e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `""`
 - nixpkgs: `/nix/store/xb087rbbnw0fdmx86s8wm86rh7da5afi-source`

### Notify maintainers

@jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/394718
