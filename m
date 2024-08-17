From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Sat, 17 Aug 2024 15:09:55 +0000
Message-ID: <335277.c2294886411@nixpkgs.nixlore.dev>
In-Reply-To: <335277@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#issuecomment-2294886411
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we’d want to do something like this:

```
emily@yuyuko ~/D/nixpkgs ((ac547f3d))> rg 'priority = .*\.priority.*[-+]' | cat
pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix:    priority = (lomiri-system-settings-unwrapped.meta.priority or 0) - 1;
pkgs/data/fonts/powerline-symbols/default.nix:    priority = (powerline.meta.priority or 0) + 1;
pkgs/tools/networking/inetutils/default.nix:    priority = (util-linux.meta.priority or 5) + 1;
pkgs/tools/networking/openssh/copyid.nix:    priority = (openssh.meta.priority or 0) - 1;
pkgs/tools/networking/maubot/wrapper.nix:    meta.priority = (unwrapped.meta.priority or 0) - 1;
pkgs/applications/window-managers/wayfire/wrapper.nix:    priority = (wayfire.meta.priority or 0) - 1;
pkgs/applications/editors/neovim/wrapper.nix:      priority = (neovim-unwrapped.meta.priority or 0) - 1;
pkgs/applications/editors/kakoune/wrapper.nix:    meta = kakoune.meta // { priority = (kakoune.meta.priority or 0) - 1; };
pkgs/development/r-modules/wrapper.nix:      priority = (R.meta.priority or 0) - 1;
pkgs/development/r-modules/wrapper-radian.nix:    priority = (radian.meta.priority or 0) - 1;
pkgs/development/tools/build-managers/gradle/default.nix:        priority = (gradle.meta.priority or 0) + 1;
pkgs/development/tools/analysis/rizin/wrapper.nix:    priority = (unwrapped.meta.priority or 0) - 1;
pkgs/applications/networking/browsers/firefox/wrapper.nix:        priority = (browser.meta.priority or 0) - 1; # prefer wrapper over the package
pkgs/applications/networking/cluster/helm/wrapper.nix:      priority = (helm.meta.priority or 0) - 1;
pkgs/development/python-modules/dnf4/wrapper.nix:    priority = (dnf4-unwrapped.meta.priority or 0) - 1;
pkgs/applications/misc/rofi/wrapper.nix:    priority = (rofi-unwrapped.meta.priority or 0) - 1;
```

Not sure whether it should go in `vim` or `tinyxxd`. (Probably the latter, actually, so we don’t interfere with e.g. `vim` vs. `neovim`.)
