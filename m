From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: init at 8.3.2
Date: Wed, 11 Sep 2024 06:27:16 +0000
Message-ID: <338794.rc1753204306@nixpkgs.nixlore.dev>
In-Reply-To: <338794.rc1740107872@nixpkgs.nixlore.dev>
References: <338794@nixpkgs.nixlore.dev> <338794.rc1740107872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338794#discussion_r1753204306
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
> @@ -248,6 +248,11 @@ in
>                .rabbitmq.url = "${cfg.rabbitmqUrl}"
>                ' /run/onlyoffice/config/default.json | sponge /run/onlyoffice/config/default.json
>  
> +            chmod u+w /run/onlyoffice/config/production-linux.json
> +            jq '
> +              .FileConverter.converter.x2tPath = "${pkgs.x2t}/bin/x2t"

I made a thing for that a while back: https://github.com/NixOS/nixpkgs/commit/20cada215ad507f74cf389efa4bbe0cb56b23c16
(requires https://github.com/NixOS/nixpkgs/commit/9b39a933b5b0b82b039459907fa4bed4f4c5e6dc and I'm not sure that's the favoured approach for actually getting into nixpkgs)
