From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Fri, 04 Apr 2025 19:55:41 +0000
Message-ID: <385143.rc2029360714@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc1970880191@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc1970880191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2029360714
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

TBH my dislike of the module system is probably most of the reason why I'm avoiding `mkIf` whenever possible. I'm a bit hyped by the reusable module system (IIRC the name right) because it's getting close to my old [nixtos idea](https://github.com/NixtOS/nixtos), though I haven't checked how it's implemented or tried it yet.

All that to say, I don't think this can be a problem, but if it's important to you just let me know and I'll adjust!
