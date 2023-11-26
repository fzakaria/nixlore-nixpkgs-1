From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: refactoring of `package` option
Date: Sun, 26 Nov 2023 13:12:37 +0000
Message-ID: <267261.c1826781310@nixpkgs.nixlore.dev>
In-Reply-To: <267261@nixpkgs.nixlore.dev>
References: <267261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267261#issuecomment-1826781310
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The wrapper is effectively a noop (just swaps sway out with a wrapper that immediately calls sway and does nothing else) if you set `wrapperFeatures.base` and `wrapperFeatures.gtk` to false, so I don't think this is an issue at all

When I was working on this #259066 had not yet been reverted, so there were other options that used `cfg.package` inside.

> and 99% of the module's features are in it

Yes, at the moment. But maybe in the future some options will be added beyond those inside the wrapper and someone will want to use the module in this way.

> On the flip side, currently you just can't install sway forks that aren't pre-wrapped and expect them to work, which kind of defies the purpose of even having a `package` option

Furthermore, even if you set a wrapped fork, the other options will not be applied to your package. At this point, the only thing you can do is write something like this:

```nix
  programs.sway.package = pkgs.sway.override {
    sway-unwrapped = pkgs.swayfx;
    extraSessionCommands = config.programs.sway.extraSessionCommands;
    extraOptions = config.programs.sway.extraOptions;
    withBaseWrapper = config.programs.sway.wrapperFeatures.base;
    withGtkWrapper = config.programs.sway.wrapperFeatures.gtk;
  };
```
