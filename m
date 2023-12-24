From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gpaste: also add to cinnamon session path + fix sessionPath
Date: Sun, 24 Dec 2023 02:16:57 +0000
Message-ID: <276377.c1868415459@nixpkgs.nixlore.dev>
In-Reply-To: <276377@nixpkgs.nixlore.dev>
References: <276377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276377#issuecomment-1868415459
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still wish to get an upstream review if possible, let's hope this can get reviewed before Mint 21.3

To do this in nixpkgs, we probably want to double check with gnome-session packaging, specifically:

- ~~[They doesn't seem to wrap `$out/bin/gnome-session`](https://github.com/NixOS/nixpkgs/blob/0b658a0ac7fac55e362c4e219bda06d9aa307417/pkgs/desktops/gnome/core/gnome-session/default.nix#L110-L114)~~: Looks like they [did not wrap libexec stuff before](https://github.com/NixOS/nixpkgs/commit/d54bfa8f4114a64747a6165c21599a5cc036e91a), so this probably does not apply to us assuming our session does not crash, though why doesn't gnome-session use `wrapGApps(NoGui)Hook`? 🤷 
- [There is another fixup](https://github.com/NixOS/nixpkgs/blob/0b658a0ac7fac55e362c4e219bda06d9aa307417/pkgs/desktops/gnome/core/gnome-session/fix-paths.patch#L11-L12): GDM has a patch that does [similar thing](https://github.com/NixOS/nixpkgs/blob/a43660271b658ad067906c10f01473cf88871c2e/pkgs/desktops/gnome-3/core/gdm/reset-environment.patch), though it probably still make sense for us to patch this, if the testing is okay.

(The patch name can probably be `0002-wayland-login-shell.patch` or something like that)

---

Otherwise LGTM, if you are happy with the patch and upstream does not respond soon feel free to merge
