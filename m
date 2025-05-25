From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 08:11:52 +0000
Message-ID: <385143.rc2106122295@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc2106002067@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc2106002067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2106122295
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -184,6 +265,255 @@ in
> [...]
> +
> +        type = lib.types.attrsOf (
> +          lib.types.submodule (
> +            { config, name, ... }:
> +            {
> +              # Options for the end-user for configuring
> +              options.defaultPath = lib.mkOption {
> +                default = modulesPath + "/../..";

This should probably work, I'm not entirely sure why I did things with way… I think I had issues with it when developing, but maybe it was due to something else. I'll try to run my systems with it and confirm everything works fine before landing!
