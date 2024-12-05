From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Thu, 05 Dec 2024 14:00:03 +0000
Message-ID: <335647.rc1871437786@nixpkgs.nixlore.dev>
In-Reply-To: <335647.patch.3aa36dd18149@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev> <335647.patch.3aa36dd18149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#discussion_r1871437786
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -1,12 +1,9 @@
> [...]
> -with lib;
> -
>  let
>    cfg = config.services.cockroachdb;
>    crdb = cfg.package;
>  
> -  startupCommand = utils.escapeSystemdExecArgs
> +  startupCommand = utils.lib.escapeSystemdExecArgs

revert
