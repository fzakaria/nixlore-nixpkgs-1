From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/realm: init
Date: Thu, 08 Feb 2024 13:34:50 +0000
Message-ID: <284419.rc1482986393@nixpkgs.nixlore.dev>
In-Reply-To: <284419.patch.86ce0733d2ca@nixpkgs.nixlore.dev>
References: <284419@nixpkgs.nixlore.dev> <284419.patch.86ce0733d2ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284419#discussion_r1482986393
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/realm.nix b/nixos/modules/services/networking/realm.nix
> @@ -0,0 +1,42 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.packages = [ cfg.package ];
> +    systemd.services.realm = {
> +      serviceConfig = {

Could use some hardening, `DynamicUsers` etc.
