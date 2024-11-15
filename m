From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Fri, 15 Nov 2024 03:39:50 +0000
Message-ID: <355716.rc1843147886@nixpkgs.nixlore.dev>
In-Reply-To: <355716.rc1842478440@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.rc1842478440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r1843147886
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,294 @@
> [...]
> +            ''
> +              cp /run/alist/new "${cfg.stateDir}/config.json"
> +              rm -f /run/alist/new
> +            ''
> +        );
> +      script = ''
> +        ${lib.optionalString (cfg.settings.scheme.cert_file != null) ''
> +          export ALIST_CERT_FILE="''${CREDENTIALS_DIRECTORY}/tls-cert"

Because of the usage of `CREDENTIALS_DIRECTORY`, I think it's impossible.
