From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Thu, 03 Apr 2025 18:37:30 +0000
Message-ID: <385143.rc2027548759@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc1970880191@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc1970880191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2027548759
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

You are correct, `mkIf` will wrap the value. However imo it's better to try to use the module system idiomatically, rather than attempt to micro-optimise these kinda things.

As for which is actually more optimal, I'm unsure. On the one hand `mkIf false` will result in one less definition being passed to the type's merge function. On the other hand, merging an empty list as one of the definitions shouldn't be expensive.

---

One scenario where `mkIf false` is better than an unconditional "empty" definition is when dealing with multiple override priorities.

E.g. a user defines `mkDefault [ "foo" ]` and some other module defines `mkIf false [ "bar" ]`. Due to using `mkIf`, the second definition is skipped and the `highestPrio` is `(mkDefault null).priority` (1000). Therefore the final value is `[ "foo" ]`.

If we tweak that example to use `if then else` or `optionals` instead of `mkIf`, then the second definition is now unconditional\* and will always override the `mkDefault` definition. Therefore the `highestPrio` will be `defaultOverridePriority` (100) and the final value will be `[ ]`.

\* the definition's _value_ is conditional, but the definition itself is not.

---

Although, in this specific scenario, it seems almost impossible that `environment.systemPackages` would ever end up with a lower priority than `defaultOverridePriority`, given it is defined by the majority of modules.
