From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: init, movim: additions + patches
Date: Thu, 11 Apr 2024 16:28:01 +0000
Message-ID: <296641.rc1561301773@nixpkgs.nixlore.dev>
In-Reply-To: <296641.rc1561247711@nixpkgs.nixlore.dev>
References: <296641@nixpkgs.nixlore.dev> <296641.rc1561247711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296641#discussion_r1561301773
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -0,0 +1,711 @@
> [...]
> +
> +      services.${phpExecutionUnit} = {
> +        after = [ "movim-data-setup.service" ];
> +        requires = [ "movim-data-setup.service" ]
> +          ++ lib.optional cfg.database.createLocally dbService;
> +      };
> +
> +      tmpfiles.settings = with cfg; {

Looks like others that are linking out of their builds like this are still using tmpfiles. Not 100% sure, but I did see most are using `"10-${pname}"`-like entries
