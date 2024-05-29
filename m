From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coolercontrol: Use user-preferred nvidia package
Date: Wed, 29 May 2024 14:43:26 +0000
Message-ID: <315627.c2137593000@nixpkgs.nixlore.dev>
In-Reply-To: <315627@nixpkgs.nixlore.dev>
References: <315627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315627#issuecomment-2137593000
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the issue you linked doesn't seem to be relevant to that

Snippets I was looking at:

> […] `nvidia-settings` needs to run under an Xorg (or wayland, with severely limited functionality) context to do anything […]

> […] depending on the implementation of WM/DE’s systemd integration, you may also need to ensure that certain environment variables (like DISPLAY for xorg and WAYLAND_DISPLAY for wayland) are set when the service runs. Systemd allows propagating and ensuring env vars through `systemctl set-environment` […]

Not sure if anything there applies to you / could help.

> `coolercontrold` logs it every time it tries to change the fan speed.

[Every fan speed change involves an invocation of `nvidia-settings` it seems](https://gitlab.com/coolercontrol/coolercontrol/-/blob/029cbe9a8a8bb26c0b8d4a9404a871e60a800e67/coolercontrold/src/repositories/gpu_repo.rs#L371-387), to that sounds correct.

---

> I would really like to know if there was some other easier way of testing than doing this? Maybe with overlays, but I'm not yet that familiar with them:
>
> ```nix
> nixpkgs-unstable.url = "github:OPNA2608/nixpkgs/fix/coolercontrold-nvidia-package";
> ```
Beats me btw. For my (non-flake) setup, I `callPackage` all of the packages from the files of the `<unstable>` channel, add them in an overlay and import the module into my config. I don't like to look at it though, so I'm not sure if that's better… :cold_sweat:
