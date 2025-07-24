From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Thu, 24 Jul 2025 15:20:19 +0000
Message-ID: <419337.rc2228836396@nixpkgs.nixlore.dev>
In-Reply-To: <419337.patch.ab7460070860@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.patch.ab7460070860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2228836396
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -81,6 +81,7 @@ let
>          ;
>        gnChromium = buildPackages.gn.overrideAttrs (oldAttrs: {
>          version = if (upstream-info.deps.gn ? "version") then upstream-info.deps.gn.version else "0";
> +        revNum = 9999; # override to prevent gn updates from causing chromium rebuilds

I don't like this, because there could be conditionals in `pkgs/by-name/gn/gn/package.nix` depending on this.
And practically speaking, updating `gn` on staging will always trigger a rebuild of `chromium`, because it is staging.

I'd rather migrate this use of `gn` in `chromium` and `electron-source` away from `gn.overrideAttrs` to `gn.override` in the spirit of #421201.

Depending on which way we go with `revNum`, this can be either be essentially a drop-in replacement or requiring some modification to `chromium`s and `electron-source`s update script.

I can help you with that. It should also ease your job as maintainer of `gn`, as I would to my changes to `gn` for `chromium` in `gn` and not in `chromium`s `gn.overrideAttrs`.

If you want to defer this to another PR to lower the scope of this PR here, that's fine with me. But please remove this line.
