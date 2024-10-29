From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: support setting custom stateDir, user and group
Date: Tue, 29 Oct 2024 18:53:01 +0000
Message-ID: <348534.rc1821380103@nixpkgs.nixlore.dev>
In-Reply-To: <348534.rc1821338894@nixpkgs.nixlore.dev>
References: <348534@nixpkgs.nixlore.dev> <348534.rc1821338894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348534#discussion_r1821380103
X-GitHub-Login: tnias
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

The PR consists of two commits. The first breaks the test (by omitting the trailing slash) and the second fixes the issue introduced by the first commit.
