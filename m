From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Wed, 24 Sep 2025 12:07:38 +0000
Message-ID: <388939.rc2375569014@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373149084@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373149084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2375569014
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,537 @@
> [...]
> +              description = "The MariaDB prefix to add to database names";
> +            };
> +          };
> +
> +          smtp_server = {
> +            default_port = mkOption {
> +              type = types.port;
> +              default = if cfg.settings.smtp_server.tls_enabled then 587 else 25;

The SMTP server only binds to one port, but that would be possible using iptables rules, should I look at that?
