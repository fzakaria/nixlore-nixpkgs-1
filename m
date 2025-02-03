From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Mon, 03 Feb 2025 22:21:27 +0000
Message-ID: <376988.c2632279126@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2632279126
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have serious doubts about the approach taken in 0a19371

> nixos/nixpkgs: make config.nixpkgs.{[...]buildPlatform,hostPlatform} write only

These particular two are well-defined, and would be ok for other code to read from, unlike `localSystem` and `crossSystem`.

> The description for options.nixpkgs.system already hints at this:

>  Neither ${opt.system} nor any other option in nixpkgs.* is meant
>  to be read by modules and configurations.
>  Use pkgs.stdenv.hostPlatform instead.

I believe I have written the error message that way because 3 years ago, these options were less stable. Recommending `pkgs.stdenv.hostPlatform` was or is the most robust way to do it during the migration away from `localSystem` + `crossSystem`, but that does not invalidate `nixpkgs.hostPlaform` or `nixpkgs.buildPlatform`.

> We can support this goal by not elaborating the systems anymore, forcing
> users to go via pkgs.stdenv.

Doesn't that just make the shape of the option value unreliable? That's how you get "works for me" situations where e.g. it's fine when `nixpkgs.hostPlatform` is a string, but not find if `nixpkgs.hostPlatform` is an attrset.

> For this to work, you should pass a fully
> elaborated system to nixpkgs' localSystem or crossSystem options.

`localSystem` and `crossSystem` are _not_ the preferred options. The are needlessly distinct from `{build,host}Platform`, and `local` and `cross` are vague-to-meaningless terms here.

To my understanding, `elaborate` should be idempotent and lossless, so we should be fixing it, not `nixos//nixpkgs.nix` or `pkgs/toplevel`.

I have been taking care of these entrypoints with great care, considering that literally everyone uses them, so seeing you break this more than once is rather painful to watch.

This code is very much subject to [Hyrum's Law](https://www.hyrumslaw.com/), and we should take that into account when making changes here.

That's part of why it's taking me more than 3 years to reduce the use of `{local,cross}System` and not even fully deprecate it.

We should consider reverting this again, so that we can find a reliable solution.
