From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "code-cursor: use chromium's inbuilt x11wayland renderer by default"
Date: Sun, 11 May 2025 11:29:23 +0000
Message-ID: <406148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406148
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8ceaa4acec7ac3111b118bc7245a18450d9033af.

This is just bad and not intended behaviour.

`x11` is the default, and setting this to "auto" means Electron will choose the platform to run automatically (potentially switching to use Wayland backend).

if an user does not want to run this app on Wayland they should unset `NIXOS_OZONE_WL` instead.

General distro wide (NixOS) expectation is that `NIXOS_OZONE_WL` will make all electron apps use Wayland backend. and this contradicts that.

If the idea is to force X11, due to upstream not having proper Wayland support, this whole line should be removed instead. https://github.com/NixOS/nixpkgs/pull/401864/files#r2083493979

---
GitHub: https://github.com/NixOS/nixpkgs/pull/406148
base-commit: 08ed87ccc6a3467c00413db3bd394a6c7682efef
