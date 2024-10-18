From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Fri, 18 Oct 2024 16:56:00 +0000
Message-ID: <341058.rc1806783000@nixpkgs.nixlore.dev>
In-Reply-To: <341058.rc1806585929@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev> <341058.rc1806585929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#discussion_r1806783000
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -70,6 +76,9 @@ in
>      };
>    };
>  
> +  config.virtualisation.diskSize = lib.mkDefault (3 * 1024);

Good catch, thank you! Just changed it to use a priority of 1490 for all of the renamed options.
