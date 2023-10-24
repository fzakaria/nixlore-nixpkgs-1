From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Tue, 24 Oct 2023 04:03:07 +0000
Message-ID: <262915.rc1369608518@nixpkgs.nixlore.dev>
In-Reply-To: <262915.rc1369094565@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.rc1369094565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1369608518
X-GitHub-Login: chayleaf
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

in my opinion, the user should handle this themselves in hook code by comparing `$WATCH_ITEM`. No need to add extra options to the module without clear use cases.
