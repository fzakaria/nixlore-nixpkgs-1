From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Thu, 05 Dec 2024 13:58:59 +0000
Message-ID: <335647.rc1871436167@nixpkgs.nixlore.dev>
In-Reply-To: <335647.patch.d575253885cd@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev> <335647.patch.d575253885cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#discussion_r1871436167
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
> @@ -19,9 +17,7 @@ with lib;
>      ])
>    );
>  
> -  config.systemd.services =
> -  let enabledRunners = filterAttrs (_: cfg: cfg.enable) config.services.github-runners;
> -  in (flip mapAttrs' enabledRunners (name: cfg:
> +  config.systemd.services = (lib.flip lib.mapAttrs' config.services.github-runners (name: cfg:

This transformation doesn't look mechanical. What's going on here?
