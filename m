From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nrfutil: reinit at 7.11.1
Date: Mon, 05 Aug 2024 00:40:06 +0000
Message-ID: <327945.rc1703431127@nixpkgs.nixlore.dev>
In-Reply-To: <327945.patch.142e77e7330f@nixpkgs.nixlore.dev>
References: <327945@nixpkgs.nixlore.dev> <327945.patch.142e77e7330f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327945#discussion_r1703431127
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -68,6 +68,8 @@
>  
>  - `nginx` package no longer includes `gd` and `geoip` dependencies. For enabling it, override `nginx` package with the optionals `withImageFilter` and `withGeoIP`.
>  
> +- `nrfutil` which previously pointed to the now-deprecated `pc-nrfutil` python package, has been repackaged under the same name with the new nrfutil tool.

Maybe it should instead be packaged as `nrf-util` to avoid the nameclash - If it's really different?

That's also what it's called in one url: https://www.nordicsemi.com/Products/Development-tools/nrf-util and the documentation (with a space)

Then we could add in a `throw` in aliases.nix as well to make it very clear for anyone who's been relying on the old tool (if you think there might be someone out there)
