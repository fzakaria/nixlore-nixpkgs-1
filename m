From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 18:12:46 +0000
Message-ID: <385143.rc1972111601@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc1970880191@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc1970880191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1972111601
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -189,6 +494,8 @@ in
>        }
>      ];
>  
> +    environment.systemPackages = lib.optional (cfg.desync != { }) upgradeDesyncsPkg;

I'm not sure I see the advantage of using `mkIf` here?
