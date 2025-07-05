From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-whatsapp: upgrade default config
Date: Sat, 05 Jul 2025 21:48:43 +0000
Message-ID: <420722.rc2187771315@nixpkgs.nixlore.dev>
In-Reply-To: <420722.patch.65a1a7985a70@nixpkgs.nixlore.dev>
References: <420722@nixpkgs.nixlore.dev> <420722.patch.65a1a7985a70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420722#discussion_r2187771315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
> @@ -8,34 +8,55 @@ let
> [...]
> +    };
> +    bridge = {
> +      command_prefix = "!wa";
> +      relay.enabled = true;
> +      permissions."*" = "relay";
> +    };
> +    database = {
> +      type = "sqlite3";

```suggestion
      type = "sqlite3-fk-wal";
```

> Jul 05 23:48:16 matrix mautrix-whatsapp[1085]: Warning: invalid database type sqlite3 in config. Autocorrecting to sqlite3-fk-wal
