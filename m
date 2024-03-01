From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Fri, 01 Mar 2024 22:31:55 +0000
Message-ID: <287565.rc1509638895@nixpkgs.nixlore.dev>
In-Reply-To: <287565.rc1501865127@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.rc1501865127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1509638895
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pingvin-share.nix b/nixos/modules/services/web-apps/pingvin-share.nix
> @@ -0,0 +1,208 @@
> [...]
> +        PORT = toString cfg.frontend.port;
> +        API_URL = "${if cfg.settings.https then "https" else "http"}://${cfg.settings.hostname}";
> +      };
> +      path = with pkgs; [ cfg.frontend.package ];
> +
> +      script = ''
> +        cd ${cfg.frontend.package}
> +        next start

Done
