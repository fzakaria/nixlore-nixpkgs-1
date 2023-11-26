From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: refactoring of `package` option
Date: Sun, 26 Nov 2023 12:19:29 +0000
Message-ID: <267261.c1826768850@nixpkgs.nixlore.dev>
In-Reply-To: <267261@nixpkgs.nixlore.dev>
References: <267261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267261#issuecomment-1826768850
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > and apply `wrapSway` to it.
> 
> But what if someone wants to pass a packet that swayWrapper should not apply to? Don't think this is a good solution

The wrapper is effectively a noop (just swaps sway out with a wrapper that immediately calls sway and does nothing else) if you set `wrapperFeatures.base` and `wrapperFeatures.gtk` to false, so I don't think this is an issue at all.

The things the wrapper does are anyway essential enough that any wlroots compositor kind of needs one, and 99% of the module's features are in it, hard to imagine a sway variant that doesn't need the wrapper and yet still wants to be usable by the module. We'd be talking a reimplementation of sway as an X11 wm or something similarly outlandish, I think it's more realistic to think that the wrapper gets expanded into some proper wayland/wlroots init infrastructure than that someone would want to use sway without it.

On the flip side, currently you just can't install sway forks that aren't pre-wrapped and expect them to work, which kind of defies the purpose of even having a `package` option.
