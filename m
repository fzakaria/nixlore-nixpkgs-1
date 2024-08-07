From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `digikam` won't start with `QT_QPA_PLATFORM=wayland` anymore
Date: Wed, 07 Aug 2024 11:46:10 +0000
Message-ID: <332981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332981
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I used to be able to run Digikam like so:

```
nix shell unstable#digikam unstable#exiftool -c digikam
```

But for a few days now, I've been getting the following error:

```
❯ nix shell unstable#digikam unstable#exiftool -c digikam
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc, xcb.

zsh: abort (core dumped)  nix shell unstable#digikam unstable#exiftool -c digikam
```

I'm running Hyprland, and setting `QT_QPA_PLATFORM=wayland` in my session. I can force the app to run by setting `QT_QPA_PLATFORM=xcb`, though things are very ugly!

### Steps To Reproduce
Steps to reproduce the behavior:

```
nix shell unstable#digikam unstable#exiftool -c digikam
```

### Expected behavior

The app should launch, respecting the configured theme.


### Notify maintainers

@emilazy - I can see you're not listed as a maintainer, though I also see a lot of commits against `digikam` - I hope it's okay to ping!

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.3, NixOS, 24.11 (Vicuna), 24.11.20240804.cb9a96f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/l0992b1shksi7k8w1x6wzi61zbs48vck-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332981
