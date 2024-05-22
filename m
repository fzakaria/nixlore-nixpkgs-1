From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 12:11:03 +0000
Message-ID: <312268.rc1609837200@nixpkgs.nixlore.dev>
In-Reply-To: <312268.rc1609463577@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev> <312268.rc1609463577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#discussion_r1609837200
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -177,7 +177,21 @@ in {
>        };
>      };
>  
> -    programs.steam.extraPackages = config.fonts.packages;
> +    programs.steam.extraPackages = config.fonts.packages ++ (

> That comment is nearly two years old. Are you sure this is still necessary? I really don't want to have code cargo-culted around without fully understanding why we're doing things.

Yes, I'm sure. I met the same problem for gamescope this year, and fixed it as this. The issue #214275 is still open. The issue has recently replied on Feb. this year, and reported that the comment has solved his/her/its problem, with two 👍 reactions.
