From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Tue, 25 Jun 2024 08:05:43 +0000
Message-ID: <272895.rc1652203304@nixpkgs.nixlore.dev>
In-Reply-To: <272895.rc1521419475@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev> <272895.rc1521419475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#discussion_r1652203304
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-access-server.nix b/nixos/modules/services/networking/wg-access-server.nix
> @@ -0,0 +1,118 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    assertions =
> +      map
> +        (attrPath:
> +          {
> +            assertion = !lib.hasAttrByPath attrPath config.services.wg-access-server.settings;
> +            message = ''
> +              {option}`services.wg-access-server.settings.${lib.concatStringsSep "." attrPath}` must befinded

I don't think this has been resolved?
