From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Fri, 18 Oct 2024 14:20:44 +0000
Message-ID: <341058.rc1806585929@nixpkgs.nixlore.dev>
In-Reply-To: <341058.patch.c6da9ef32d63@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev> <341058.patch.c6da9ef32d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#discussion_r1806585929
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -70,6 +76,9 @@ in
>      };
>    };
>  
> +  config.virtualisation.diskSize = lib.mkDefault (3 * 1024);

This could potentially break someones config because previously this option was set via `mkOptionDefault` i.e. 1500. If someone set this value via `mkDefault` in their own config, it would've overriden the value. Now it doesn't anymore.

Maybe it's better to set this to 1500 -1 so that it overrides the default value from the option but can still be overriden via `mkDefault`. I don't have a super strong opinion though.
