From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/your_spotify: init at 1.10.1
Date: Thu, 07 Mar 2024 15:38:27 +0000
Message-ID: <293817.rc1516377622@nixpkgs.nixlore.dev>
In-Reply-To: <293817.rc1514928670@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev> <293817.rc1514928670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817#discussion_r1516377622
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/your_spotify.nix b/nixos/modules/services/web-apps/your_spotify.nix
> @@ -0,0 +1,186 @@
> [...]
> +          "@system-service"
> +          "@pkey"
> +        ];
> +        UMask = "0077";
> +      };
> +      wantedBy = ["multi-user.target"];
> +    };
> +    services.nginx = mkIf (cfg.nginxVirtualHost != null) {

It works as is and I didn't want to specify more than necessary to not make assumption about end users network setup.
