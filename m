From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Thu, 24 Jul 2025 19:47:41 +0000
Message-ID: <419337.rc2229437754@nixpkgs.nixlore.dev>
In-Reply-To: <419337.rc2228836396@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.rc2228836396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2229437754
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -81,6 +81,7 @@ let
>          ;
>        gnChromium = buildPackages.gn.overrideAttrs (oldAttrs: {
>          version = if (upstream-info.deps.gn ? "version") then upstream-info.deps.gn.version else "0";
> +        revNum = 9999; # override to prevent gn updates from causing chromium rebuilds

> I don't like this, because there could be conditionals in pkgs/by-name/gn/gn/package.nix depending on this.

Not a fan of this approach either but currently the `revNum` is also not accurate since it is not overridden at all, which is why I thought it's acceptable.

> And practically speaking, updating gn on staging will always trigger a rebuild of chromium, because it is staging.

Could you explain? I think that, unless there are some major changes to `pkgs/by-name/gn/gn/package.nix`, updating `src` revision and hash would mean that chromium is unaffected.
