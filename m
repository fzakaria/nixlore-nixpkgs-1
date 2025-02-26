From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 18:53:54 +0000
Message-ID: <385143.rc1972175956@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc1970880191@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc1970880191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1972175956
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -189,6 +494,8 @@ in
>        }
>      ];
>  
> +    environment.systemPackages = lib.optional (cfg.desync != { }) upgradeDesyncsPkg;

`optional false` results in a definition of `[ ]` while `mkIf false` (usually\*) results in no definition.

Practically speaking, there's not _much_ difference to the final value. But there is a subtle difference in how the definitions get merged, how they'd appear in warnings, etc.

\* one exception being "lazy" types that have an `emptyValue` used when undefined
