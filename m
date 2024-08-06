From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nrfutil: reinit at 7.11.1
Date: Tue, 06 Aug 2024 10:58:50 +0000
Message-ID: <327945.rc1705335996@nixpkgs.nixlore.dev>
In-Reply-To: <327945.rc1703431127@nixpkgs.nixlore.dev>
References: <327945@nixpkgs.nixlore.dev> <327945.rc1703431127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327945#discussion_r1705335996
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -68,6 +68,8 @@
>  
>  - `nginx` package no longer includes `gd` and `geoip` dependencies. For enabling it, override `nginx` package with the optionals `withImageFilter` and `withGeoIP`.
>  
> +- `nrfutil` which previously pointed to the now-deprecated `pc-nrfutil` python package, has been repackaged under the same name with the new nrfutil tool.

While the documentation calls the tool `nRF Util`, the canonical lowercase name for the tool is `nrfutil`. The url piece is probably a slug for the page title. If you go through the docs searching for `nrf-util`, you will find no real hits: https://docs.nordicsemi.com/search?bundle=nrfutil&q=nrf-util

While I agree that it would be nice to give some sort of warning to existing users, I don't think it is worth the lost discoverability of using it's normal naming. If there is any other way i can make the change more clear than the release note entry, I'd be happy to do so.

> If it's really different?

I think I was a bit unclear - the intent and the problem the tool is trying to solve is the same as the old one. The implementation, the distribution and the API is different. The new tool is supposed to be a superset of the old one. In a sense, it's an upgrade (or rather a rewrite) with very breaking changes.

We could alternatively move the old package to `pythonPackages` or rename it to `pc-nrfutil`, but considering it's deprecated I think it might be reasonable to just drop it as well.
