From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add support for building fully dm-verity protected images with systemd-repart
Date: Fri, 20 Sep 2024 12:11:20 +0000
Message-ID: <343252.rc1768484153@nixpkgs.nixlore.dev>
In-Reply-To: <343252.rc1768476366@nixpkgs.nixlore.dev>
References: <343252@nixpkgs.nixlore.dev> <343252.rc1768476366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343252#discussion_r1768484153
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
> @@ -0,0 +1,198 @@
> [...]
> +                # add entry to inject UKI into ESP
> +                echo '${copyUki}' >> $finalRepartDefinitions/${cfg.partitionIds.esp}.conf
> +              '';
> +
> +              preBuild = ''
> +                # check that we build the final image with the same intermediate image for
> +                # which the injected UKI was built by comparing the UKI cmdline with the repart output
> +                # of the intermediate image

Sure, I reasoned about this only in the commit message
