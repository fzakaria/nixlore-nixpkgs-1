From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Tue, 03 Dec 2024 11:47:43 +0000
Message-ID: <357229.rc1867574295@nixpkgs.nixlore.dev>
In-Reply-To: <357229.rc1866518510@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.rc1866518510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1867574295
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kanboard.nix b/nixos/modules/services/web-apps/kanboard.nix
> @@ -0,0 +1,158 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    users.users.${cfg.user} = {
> +      isSystemUser = true;
> +      group = config.services.nginx.group;

There’s no specific reason for this. I noticed that other `nixos/web-apps` mix different groups, with some, like [castopod](https://github.com/NixOS/nixpkgs/blob/6d8ddd87dc098ac9fb0468a80d2d94c400c5f856/nixos/modules/services/web-apps/castopod.nix#L312-L316), [cloudlog](https://github.com/NixOS/nixpkgs/blob/6d8ddd87dc098ac9fb0468a80d2d94c400c5f856/nixos/modules/services/web-apps/cloudlog.nix#L496-L500), [filesender](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/filesender.nix), using the NGINX group, while others, like [Writefreely](https://github.com/NixOS/nixpkgs/blob/f49f947ec4a6d313697595e17ff06568c65abdab/nixos/modules/services/web-apps/writefreely.nix#L156-L160), use a different group. I also couldn’t find a official guideline covering this topic.

Although I don't think it's strictly required, I do agree with you that using a different group might be better. So, I’ll change it to an option.
