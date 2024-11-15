From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: Add Update on Shutdown
Date: Fri, 15 Nov 2024 21:27:15 +0000
Message-ID: <354443.rc1844524151@nixpkgs.nixlore.dev>
In-Reply-To: <354443.patch.555b3e59e0b6@nixpkgs.nixlore.dev>
References: <354443@nixpkgs.nixlore.dev> <354443.patch.555b3e59e0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354443#discussion_r1844524151
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -158,113 +180,185 @@ in {
> [...]
> +          config.nix.envVars
> +          // {
> +            inherit (config.environment.sessionVariables) NIX_PATH;
> +            HOME = "/root";
> +          }
> +          // config.networking.proxy.envVars;
> +
> +        path = with pkgs; [

I'd prefer avoiding `with`, especially in this situation, because some of the entries in the list are not from `pkgs`.
