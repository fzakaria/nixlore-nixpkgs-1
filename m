From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: 11.5.1 -> 11.6.0
Date: Tue, 21 Nov 2023 14:31:12 +0000
Message-ID: <268785.rc1400690556@nixpkgs.nixlore.dev>
In-Reply-To: <268785.patch.ab5cbf47a17e@nixpkgs.nixlore.dev>
References: <268785@nixpkgs.nixlore.dev> <268785.patch.ab5cbf47a17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268785#discussion_r1400690556
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
> @@ -7,17 +7,19 @@
> [...]
> -  packageVersion = "11.5.1";
> +  packageVersion = "11.6.0";
>    applicationName = "Floorp";
>    binaryName = "floorp";
> -  version = "155.4.0";
> +
> +  # Must match the contents of `browser/config/version.txt` in the source tree
> +  version = "155.5.0";

I don't understand how these version numbers relate to Mozilla's versioning. Firefox mainline is at 120.0 right now, and ESR at 115.5.0.

The `buildMozillaMach` function uses `version` to conditionally applies patches. That's probably going to break things some day.
