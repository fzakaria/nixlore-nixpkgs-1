From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: add apple emojis
Date: Wed, 05 Mar 2025 18:14:08 +0000
Message-ID: <345265.rc1981927966@nixpkgs.nixlore.dev>
In-Reply-To: <345265.rc1981493521@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev> <345265.rc1981493521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265#discussion_r1981927966
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/signal-desktop-apple-emoji.nix b/pkgs/by-name/si/signal-desktop/signal-desktop-apple-emoji.nix
> @@ -0,0 +1,9 @@
> +{ callPackage }:
> +callPackage ./generic.nix { } rec {
> +  pname = "signal-desktop";
> +  dir = "Signal";
> +  version = "7.34.0";
> +  url = "https://updates.signal.org/desktop/apt/pool/s/signal-desktop/signal-desktop_${version}_amd64.deb";

> I don't like that we are duplicating so much information.

Well, we can move some of the arguments (`pname`, `dir`) to the defaults of the constructor.

https://github.com/NixOS/nixpkgs/blob/6e96684190af83fe2d2fbd7f41573899b80c42f5/pkgs/by-name/si/signal-desktop/generic.nix#L54-L60

> Maybe we can just record the hash for the different FOD?

I think we need to keep at a minimum `version`, `hash`, and `url` though.

> Or maybe tackle it more clever to only require one FOD?

There's nothing fundamental preventing this, I think the main reason is `nix-update` can only update packages and not expressions (see https://github.com/NixOS/nixpkgs/pull/345265#discussion_r1781901483) but you'll have to ask the maintainers for specifics. For this PR in particular one FOD isn't possible I think, for the reasons stated in https://github.com/NixOS/nixpkgs/pull/345265#discussion_r1780211052 (caching).
