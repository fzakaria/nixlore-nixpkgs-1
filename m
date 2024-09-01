From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: init at 8.3.2
Date: Sun, 01 Sep 2024 13:41:16 +0000
Message-ID: <338794.rc1740107872@nixpkgs.nixlore.dev>
In-Reply-To: <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
References: <338794@nixpkgs.nixlore.dev> <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338794#discussion_r1740107872
X-GitHub-Login: raboof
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

(should make a proper module option to specify this)
