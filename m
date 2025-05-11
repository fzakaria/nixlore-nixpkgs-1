From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: automatically import system certificates
Date: Sun, 11 May 2025 20:42:10 +0000
Message-ID: <405873.rc2083616830@nixpkgs.nixlore.dev>
In-Reply-To: <405873.rc2083214337@nixpkgs.nixlore.dev>
References: <405873@nixpkgs.nixlore.dev> <405873.rc2083214337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405873#discussion_r2083616830
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1205,6 +1205,8 @@ in
>  
>                ${lib.getExe occ} upgrade
>  
> +              ${lib.getExe occ} security:certificates:import /etc/ssl/certs/ca-certificates.crt

> You probably missed it, but I also said that the integrity check is really not necessary for NixOS, so we agree on this 🤝

Oopsie, yes indeed :see_no_evil: 

I'm wondering if we should disable the integrity check by default here actually. Wdyt?

> Uhm that's really odd... But it seems like the patch is gone now because it was reverted/fixed upstream?

Yes it was. I think I wasn't entirely clear on this: my point was not that the integrity check didn't complain (it did back then), but that there's a precedent for this approach.

> Since we rather need something now than in a few years this is really not a viable option (although it is the correct one).

Agreed. This is mostly me hoping that we can eventually drop the customizations on our end in the long run.
