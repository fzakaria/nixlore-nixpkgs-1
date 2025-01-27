From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Mon, 27 Jan 2025 09:28:22 +0000
Message-ID: <287236.rc1930212710@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1843808807@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1843808807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1930212710
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -711,7 +711,7 @@ Use `services.pipewire.extraConfig` or `services.pipewire.configPackages` for Pi
>    and `services.kavita.settings.IpAddresses`. The file at `services.kavita.tokenKeyFile` now needs to contain a secret with
>    512+ bits instead of 128+ bits.
>  
> -- `services.netbird` now allows running multiple tunnels in parallel through [`services.netbird.tunnels`](#opt-services.netbird.tunnels).
> +- `services.netbird` now allows running multiple tunnels in parallel through [`services.netbird.tunnels`](#opt-services.netbird.clients).

Ah yes, as I've found there are a lot of variants of that helper in `lib/modules.nix`. We need one that renders the old option to the manual, so the original anchor is created. It seems that there's none which both renders the alias to the manual *and* throws an evaluation warning, so eventually we should add that. To get this PR in, please use `mkAliasOptionModule` -- this will allow users to use any of those names, and we'll hopefully fix up the warning/rendering behavior until the next stable release.

Btw not changing release notes was not monitored and couldn't be enforced without the redirects mechanism that now grinds us down (for the right reasons).  So anything before December 2024 was "whatever".
