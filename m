From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Wed, 12 Feb 2025 13:40:37 +0000
Message-ID: <378966.rc1952668633@nixpkgs.nixlore.dev>
In-Reply-To: <378966.rc1951849847@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.rc1951849847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1952668633
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-alertmanager.nix b/nixos/modules/services/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,81 @@
> [...]
> +        DynamicUser = true;
> +        Restart = "always";
> +        RestartSec = "10s";
> +        ExecStart = lib.getExe cfg.package;
> +      };
> +      environment = {
> +        APP_PORT = toString cfg.port;
> +        APP_ALERTMANAGER_SECRET = lib.fileContents cfg.secretFile;

Both of these are secrets, I went this route because I thought we couldn't avoid the secrets being in the store due to matrix-alertmanager expecting them as environment variables. I'll take a look at the examples and change things accordingly, thank you!
