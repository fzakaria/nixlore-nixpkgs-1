From: "senseab" <senseab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crproxy: init module crproxy
Date: Thu, 02 Jan 2025 00:22:27 +0000
Message-ID: <356098.rc1900483398@nixpkgs.nixlore.dev>
In-Reply-To: <356098.rc1899547872@nixpkgs.nixlore.dev>
References: <356098@nixpkgs.nixlore.dev> <356098.rc1899547872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356098#discussion_r1900483398
X-GitHub-Login: senseab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crproxy.nix b/nixos/modules/services/networking/crproxy.nix
> @@ -0,0 +1,169 @@
> [...]
> +
> +    behindProxy = mkOption {
> +      default = false;
> +      example = literalExpression ''
> +        true
> +      '';
> +      type = types.bool;
> +      description = "Behind the reverse proxy, such as nginx";

This option is enabled when the crproxy is fronted by nginx, allowing it to receive HTTP headers from nginx and ensuring that the crproxy can function properly.
