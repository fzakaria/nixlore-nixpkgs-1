From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uwsm: 0.17.0 -> 0.17.2, fix paths and deps by wrapping the binaries
Date: Fri, 26 Jul 2024 21:25:46 +0000
Message-ID: <330245.c2253528614@nixpkgs.nixlore.dev>
In-Reply-To: <330245@nixpkgs.nixlore.dev>
References: <330245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330245#issuecomment-2253528614
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @JohnRTitor.
I am happy to see that you have followed my discussions over at the [uwsm](https://github.com/Vladimir-csp/uwsm/pull/34) repo and have taken it as an inspiration to make the PR.

But I would've liked it if you could've waited maybe a bit longer before opening this PR, as my main goal was to first create a solid flake and shake all of the bugs out before pushing it into nixpkgs. Ideally, while discussing possible upstream changes and learning from other Nixpkgs Wayland modules. :/

Second, if you copy my patches and request a review from me, it has a bitter taste since you only add yourself as the maintainer & do not add me as a co-author to the init commit.

But moving on. Please have a look at my `draft` branch on [uwsm-nix](https://github.com/kai-tub/uwsm-nix/tree/draft).
I have added NixOS module tests in `flake.nix` that check if hyprland, sway & wayfire correctly boot.

In `module.nix` I have created the module implementation with quite a bit of comments about my reasoning (+ quite some out-dated and messy information but I wasn't really planning on sharing it yet, sorry for that).

The TL;DR is: I would like to avoid _injecting_ the different Wayland packages into `uwsm` wrapper. Apart from the additional derivations (for each activated compositor one), the big issue is that it might point to the _wrong_ package. If you have a look at the `wayfire` or `sway` module, you will see that the actual package isn't `pkgs.sway` but rather a package with custom overlays applied to it https://github.com/NixOS/nixpkgs/blob/5ad6a14c6bf098e98800b091668718c336effc95/nixos/modules/programs/wayland/sway.nix#L17-L38

To get access to the _real_ packages, you need to access [services.displayManager.sessionPackages](https://github.com/NixOS/nixpkgs/blob/0c53b6b8c2a3e46c68e04417e247bba660689c9d/nixos/modules/services/display-managers/default.nix#L188C5-L188C40) (if I understand it correctly).

In my most recent iteration, I have avoided this issue by simply injecting all of the `sessionPackages` (including my newly build uwsm-based ones) into the `systemd.user.extraConfig` 

https://github.com/kai-tub/uwsm-nix/blob/cea3b709c4dfdddaaec9d66a8f0f6d5c20edf16b/nix/module.nix#L130-L134

as it was done in #320737. Ahhh. But I see that you are working on an alternative solution in #322000, nice!

But yeah, simply calling the full path would be easiest, but _is not_ supported by `uswm`.
If https://github.com/Vladimir-csp/uwsm/issues/35 does get resolved, there might be a way to simply use the "default" desktop entry files.

I have changed it locally to calling the `.desktop` files instead without the systemd modification and it _seems_ to work. But as I couldn't fully grasp the `uwsm` code and wasn't sure if it would break in the future, I asked the question in https://github.com/Vladimir-csp/uwsm/issues/35 ;)
