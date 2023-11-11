From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plausible, nixos/plausible: Add `listenAddress` option
Date: Sat, 11 Nov 2023 20:23:24 +0000
Message-ID: <266702.rc1390281266@nixpkgs.nixlore.dev>
In-Reply-To: <266702.patch.65a471717c53@nixpkgs.nixlore.dev>
References: <266702@nixpkgs.nixlore.dev> <266702.patch.65a471717c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266702#discussion_r1390281266
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -180,7 +180,8 @@ in {
>        enable = true;
>      };
>  
> -    services.epmd.enable = true;
> +    # See note [plausible-needs-no-erlang-distributed-features].
> +    services.epmd.enable = false;

The default for `services.epmd` is false, so just unsetting the option would do what we want, setting it explicitely to `false` might clash with another service using it and break some setups.
