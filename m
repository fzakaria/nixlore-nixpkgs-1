From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victorialogs: init module
Date: Thu, 20 Feb 2025 10:27:55 +0000
Message-ID: <376834.rc1963295731@nixpkgs.nixlore.dev>
In-Reply-To: <376834.patch.a3827a595e3f@nixpkgs.nixlore.dev>
References: <376834@nixpkgs.nixlore.dev> <376834.patch.a3827a595e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376834#discussion_r1963295731
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victorialogs.nix b/nixos/modules/services/databases/victorialogs.nix
> @@ -0,0 +1,125 @@
> [...]
> +      };
> +
> +      postStart =
> +        let
> +          bindAddr = (optionalString (hasPrefix ":" cfg.listenAddress) "127.0.0.1") + cfg.listenAddress;
> +        in
> +        mkBefore ''
> +          until ${getBin pkgs.curl}/bin/curl -s -o /dev/null http://${bindAddr}/ping; do

Should be checking `/-/healthy`, ~~otherwise the service would fail if basic auth is enabled. FWIW VictoriaMetrics module has the same bug (and I assume this was copied from there).~~

Edit: ah, nevermind the second part about the basic auth. Though this would fail if TLS is enabled.
