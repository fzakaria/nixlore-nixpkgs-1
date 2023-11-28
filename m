From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/maubot: init
Date: Tue, 28 Nov 2023 11:18:04 +0000
Message-ID: <265368.rc1407604890@nixpkgs.nixlore.dev>
In-Reply-To: <265368.rc1407544161@nixpkgs.nixlore.dev>
References: <265368@nixpkgs.nixlore.dev> <265368.rc1407544161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265368#discussion_r1407604890
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/maubot.nix b/nixos/modules/services/matrix/maubot.nix
> @@ -0,0 +1,445 @@
> [...]
> +        '';
> +      }
> +    ];
> +
> +    services.postgresql = lib.mkIf hasLocalPostgresDB {
> +      enable = true;
> +      ensureDatabases = map (x: x.database) parsedLocalPostgresDBs;
> +      ensureUsers = map (x: { name = x.username; }) parsedLocalPostgresDBs;

I can change it to `ensureDBOwnership = lib.mkIf (x.database == x.username) true`, or we can merge https://github.com/NixOS/nixpkgs/pull/268828 first
