From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 03:39:54 +0000
Message-ID: <385143.rc1970853654@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1970853654
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +252,233 @@ in
> [...]
> +        type = lib.types.attrsOf (
> +          lib.types.submodule (
> +            { config, name, ... }:
> +            {
> +              # Options for the end-user for configuring
> +              options.defaultPath = lib.mkOption {
> +                default = modulesPath + "/../..";
> +                defaultText = "<Path of the nixpkgs evaluation the auto-upgrade module is part of>";

```suggestion
                defaultText = lib.literalMD "Path of the nixpkgs evaluation the auto-upgrade module is part of";
```
