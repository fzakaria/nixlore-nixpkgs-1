From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bash-completion: add completion.package option, drop with lib
Date: Wed, 10 Apr 2024 12:12:25 +0000
Message-ID: <291552.rc1559328524@nixpkgs.nixlore.dev>
In-Reply-To: <291552.patch.1c60f0a9a01c@nixpkgs.nixlore.dev>
References: <291552@nixpkgs.nixlore.dev> <291552.patch.1c60f0a9a01c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291552#discussion_r1559328524
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/bash-completion.nix b/nixos/modules/programs/bash/bash-completion.nix
> @@ -1,18 +1,18 @@
> [...]
> -  options = {
> -    programs.bash.enableCompletion = mkEnableOption (lib.mdDoc "Bash completion for all interactive bash shells") // {
> +  options.programs.bash = {
> +    enableCompletion = lib.mkEnableOption (lib.mdDoc "Bash completion for all interactive bash shells") // {
>        default = true;
>      };
> +
> +    completionPackage = lib.mkPackageOption pkgs "bash-completion" { };

Maybe `completion.{enable,package}`?
