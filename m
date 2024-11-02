From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/26] Xfce 4.20
Date: Sat, 02 Nov 2024 03:23:21 +0000
Message-ID: <353048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353048
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates Xfce to 4.20, [released on Dec 15th](https://xfce.org/about/news/?post=1734220800).

- Wayland session is still [experimental](https://wiki.xfce.org/releng/wayland_roadmap) and requires opt-in using `enableWaylandSession` option.
- Overriding Wayland compositor is possible using `waylandSessionCompositor` option, but you might need to take care [`xfce4-session`](https://gitlab.xfce.org/xfce/xfce4-session/-/merge_requests/49), [`dbus-update-activation-environment`](https://github.com/labwc/labwc/blob/eaf11face68ee1f1bcc7ce1498304ca8c108c8ba/src/config/session.c#L234) and [`systemctl --user import-environment`](https://github.com/labwc/labwc/blob/eaf11face68ee1f1bcc7ce1498304ca8c108c8ba/src/config/session.c#L239) on startup.
- For new Xfce installations, default panel layout has [changed](https://gitlab.xfce.org/xfce/xfce4-panel/-/merge_requests/158/diffs) to not include external panel plugins by default. You can still add them yourself using the "Panel Preferences" dialog.

### Todos

- [x] [Fix plugin "(null)" could not be loaded issue](https://gitlab.xfce.org/xfce/xfce4-panel/-/merge_requests/155).
- [x] [Fix xfce-wayland + lightdm setup](https://gitlab.xfce.org/xfce/xfce4-session/-/merge_requests/68).
- Make sure everything matches [what the wayland roadmap says](https://wiki.xfce.org/releng/wayland_roadmap).
  - [x] xfce4-pulseaudio-plugin libxfce4windowing support.
  - [x] xfce4-docklike-plugin libxfce4windowing support.
- [x] Wait for Budgie desktop fixes for libxfce4windowing.
- [x] Wait for the actual release.
- [x] Write release notes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/353048
base-commit: 461b8a40abb5f6e1087663d62d51a34c7fea82ac
