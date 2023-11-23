From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {wlroots_0_17, tinywl, dwl, waybox, wio}: update
Date: Thu, 23 Nov 2023 08:45:16 +0000
Message-ID: <269359.c1823999888@nixpkgs.nixlore.dev>
In-Reply-To: <269359@nixpkgs.nixlore.dev>
References: <269359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269359#issuecomment-1823999888
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hyprland uses [a specific version of wlroots](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix). Is there anything that needs to be adjusted after wlroots 0.17 is released?

Currently, the way we add `libdisplayinfo` and `libliftoff` to `buildInputs` is done through `overrideAttrs`, but that will no longer be needed, so we will only need to pass the new versions to `override`, which simplifies things. We can also remove `hwdata` from there.
