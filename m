From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: support setting custom stateDir, user and group
Date: Tue, 29 Oct 2024 18:19:00 +0000
Message-ID: <348534.rc1821338894@nixpkgs.nixlore.dev>
In-Reply-To: <348534.patch.59b354da6476@nixpkgs.nixlore.dev>
References: <348534@nixpkgs.nixlore.dev> <348534.patch.59b354da6476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348534#discussion_r1821338894
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -386,9 +394,9 @@ in
> [...]
>          r ${config.environment.etc."os-release".source},
>          r ${config.environment.etc."lsb-release".source},
> -        owner rwk /var/lib/murmur/murmur.sqlite,
> -        owner rw /var/lib/murmur/murmur.sqlite-journal,
> -        owner r /var/lib/murmur/,
> +        owner rwk ${cfg.stateDir}/murmur.sqlite,
> +        owner rw ${cfg.stateDir}/murmur.sqlite-journal,
> +        owner r ${cfg.stateDir},

Please add the trailing slash here as this commit is breaking it.
