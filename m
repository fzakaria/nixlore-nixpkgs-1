From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Mon, 23 Oct 2023 18:30:04 +0000
Message-ID: <262915.rc1369094565@nixpkgs.nixlore.dev>
In-Reply-To: <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1369094565
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/certspotter.nix b/nixos/modules/services/monitoring/certspotter.nix
> @@ -0,0 +1,126 @@
> [...]
> +      description = ''
> +        Path to the `sendmail` binary. By default, the local sendmail wrapper is used
> +        (see `config.services.mail.sendmailSetuidWrapper`).
> +      '';
> +      example = lib.literalExpression ''"''${pkgs.system-sendmail}/bin/sendmail"'';
> +    };
> +
> +    watchlist = lib.mkOption {

Perhaps it would make sense to specify hooks per watchlist entry? (We can trivially multiplex them.)
