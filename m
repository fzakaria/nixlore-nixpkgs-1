From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Fri, 21 Mar 2025 12:35:11 +0000
Message-ID: <388939.rc2007492823@nixpkgs.nixlore.dev>
In-Reply-To: <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2007492823
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,530 @@
> [...]
> +              default = if cfg.settings.smtp_server.tls_enabled then 587 else 25;
> +              defaultText = literalExpression "if config.services.postal.settings.smtp_server.tls_enabled then 587 else 25";
> +              description = "The default port the SMTP server should listen on unless overriden by the PORT environment variable";
> +            };
> +
> +            default_bind_address = mkOption {
> +              type = types.str;
> +              default = "::";

I'm not too happy with the mixture of v4 only binds everywhere except here, can you look into binding to v6 and v4 for binds or use unix sockets where possible?
