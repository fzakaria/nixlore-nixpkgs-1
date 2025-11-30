From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Sun, 30 Nov 2025 22:20:49 +0000
Message-ID: <422550.rc2575015485@nixpkgs.nixlore.dev>
In-Reply-To: <422550.rc2531755924@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev> <422550.rc2531755924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#discussion_r2575015485
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix b/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix
> @@ -0,0 +1,586 @@
> [...]
> +        https://github.com/akpw/mktxp
> +
> +        Note that setting this option is mutually exclusive with setting
> +        the `settings` option.
> +      '';
> +    };
> +
> +    settings =

I agree somewhat, my first attempt at this was a simple plain attrset, we then discussed the `pkgs.formats.ini` format and also agreed to restructure and capture all of these variables, so I rewrote it and captured all of the currently defined options. I do agree that it brings some degree of instability to the module, but I also see the value of having all of these options documented and being able to spin up prometheus exporters just by searching and browsing https://search.nixos.org/options which is one of the main strength of our ecosystem, just being able to browse through options and nix code without looking through 10 other repos and documentations.

Now ... Thinking about this more I am probably fine with either having **them all covered or none at all**, I would leave that up to your judgement but I think that I am opposed to having **just some of them covered** since that would create another problem of having to define some reasonable and measurable threshold for which options would be covered and not and that kind of complicates maintenance + updating in the future. Plus I feel like all of these thresholds would be a bit vague in nature.

=> What would you prefer?

**Note1**: Practically speaking and looking through mktxp history and changelog it doesn't seem like they really change options, just add new ones, so that's another thing to consider.

**Note2:** I have been running this setup for over a month on both my personal server and work related servers and their associated mikrotik devices and even including the latest update I haven't had any issues, but yeah I still agree with your point.
