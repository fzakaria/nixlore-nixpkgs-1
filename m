From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Sat, 03 Jan 2026 20:28:58 +0000
Message-ID: <332296.rc2659134202@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r2659134202
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,266 @@
> [...]
> +    # OTBR needs to publish its addresses via avahi
> +    services.avahi = {
> +      enable = true;
> +      publish = {
> +        enable = true;
> +        userServices = true;
> +      };
> +    };

`avahi` isn't the only services offering multicast DNS, e.g. `systemd-resolved` can also be configured to provide mDNS.

I think the enable options here should at least use `lib.mkDefault` instead to allow users to opt out of avahi, if they use another provider.
