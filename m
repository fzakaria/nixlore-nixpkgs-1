From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Wed, 15 Jan 2025 21:18:44 +0000
Message-ID: <374132.rc1917347340@nixpkgs.nixlore.dev>
In-Reply-To: <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r1917347340
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/vencloud.nix b/nixos/modules/services/web-servers/vencloud.nix
> @@ -0,0 +1,100 @@
> [...]
> +          DISCORD_CLIENT_ID = mkOption {
> +            type = types.nullOr types.int;
> +            default = null;
> +            example = 321436435432;
> +            description = "The client id that should be used for discord OAuth";
> +          };
> +
> +          DISCORD_CLIENT_SECRET = mkOption {

Secrets should be always read from a file.
You could add a clientSecretFile option and use LoadCredential to load it into the systemd service with `systemd-creds`.
