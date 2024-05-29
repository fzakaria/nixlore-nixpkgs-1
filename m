From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] Revert "[24.05] Revert "nixos/steam: add option fontPackages"", backport #315149
Date: Wed, 29 May 2024 17:28:22 +0000
Message-ID: <315674.rc1619246091@nixpkgs.nixlore.dev>
In-Reply-To: <315674.rc1619189345@nixpkgs.nixlore.dev>
References: <315674@nixpkgs.nixlore.dev> <315674.rc1619189345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315674#discussion_r1619246091
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -172,6 +185,8 @@ in {
>        };
>      };
>  
> +    programs.steam.extraPackages = cfg.fontPackages;

I still cannot see why the default non-empty `cfg.fontPackages` is a breaking change.  Since the type of `programs.steam.extraPackages` is a list, the value of `programs.steam.extraPackages` is the merge (concat) result of newly added `cfg.fontPackages` and users' config.
