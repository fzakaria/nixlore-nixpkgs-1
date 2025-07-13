From: "barsikus007" <barsikus007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegram-desktop: WebApp crashes whole app
Date: Sun, 13 Jul 2025 17:27:58 +0000
Message-ID: <424868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424868
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

ayugram-desktop (and probably telegram-desktop itself), crashes, when any WebApp is opened [OG repo bug report](https://github.com/telegramdesktop/tdesktop/issues/29236)

one is workarounds is to pass GDK_GL=disable variable like this: `GDK_GL=disable ayugram-desktop` (so, possible fix is to embed this var in package, or to make it toggle-able)

as it is, probably, telegram-desktop bug, I'll mention its maintainers, if confirmed

### Steps to reproduce

same as in #227930 
1. Open a chat with the demo bot [@DurgerKingBot](https://t.me/durgerkingbot).
2. Click the "Order Food" 
3. telegram-desktop crashes

### Expected behaviour

no crash

### Screenshots

_No response_

### Relevant log output

```console
# ayugram-desktop crashes with log like this:

QWindow::setWindowStates does not accept Qt::WindowActive

(.ayugram-desktop-wrapped:855062): Gdk-CRITICAL **: 20:11:58.624: gdk_monitor_get_workarea: assertion 'GDK_IS_MONITOR (monitor)' failed

(.ayugram-desktop-wrapped:855062): Gdk-CRITICAL **: 20:11:58.655: gdk_monitor_get_workarea: assertion 'GDK_IS_MONITOR (monitor)' failed

(.ayugram-desktop-wrapped:855062): Gdk-CRITICAL **: 20:11:58.997: gdk_monitor_get_workarea: assertion 'GDK_IS_MONITOR (monitor)' failed

(.ayugram-desktop-wrapped:855062): Gdk-CRITICAL **: 20:11:58.999: gdk_monitor_get_workarea: assertion 'GDK_IS_MONITOR (monitor)' failed
Gdk-Message: 20:12:10.585: Error reading events from display: Broken pipe
Gdk-Message: 20:12:10.585: Error flushing display: Connection reset by peer
zsh: segmentation fault (core dumped)  ayugram-desktop


# with environment variable set it prints this:

QWindow::setWindowStates does not accept Qt::WindowActive

(.ayugram-desktop-wrapped:860830): Gdk-CRITICAL **: 20:20:53.184: gdk_monitor_get_workarea: assertion 'GDK_IS_MONITOR (monitor)' failed

(.ayugram-desktop-wrapped:860830): Gdk-CRITICAL **: 20:20:53.211: gdk_monitor_get_workarea: assertion 'GDK_IS_MONITOR (monitor)' failed

** (.ayugram-desktop-wrapped:860830): WARNING **: 20:20:53.211: Disabled hardware acceleration because GTK failed to initialize GL: GL support disabled via GDK_DEBUG.

(.ayugram-desktop-wrapped:860830): Gdk-CRITICAL **: 20:20:53.564: gdk_monitor_get_workarea: assertion 'GDK_IS_MONITOR (monitor)' failed

(.ayugram-desktop-wrapped:860830): Gdk-CRITICAL **: 20:20:53.565: gdk_monitor_get_workarea: assertion 'GDK_IS_MONITOR (monitor)' failed
```

### Additional context

_No response_

### System metadata

```sh
:) nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250710.10e6872`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/f4989aa56frar4hhr107kg3dxmvv4g9h-source`
```

### Notify maintainers

@kaeeraa 
@s0me1newithhand7s 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/424868
