From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: Support remote databases
Date: Wed, 15 Jan 2025 20:57:38 +0000
Message-ID: <368137.rc1917325267@nixpkgs.nixlore.dev>
In-Reply-To: <368137.patch.fe0b1ecf0a05@nixpkgs.nixlore.dev>
References: <368137@nixpkgs.nixlore.dev> <368137.patch.fe0b1ecf0a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368137#discussion_r1917325267
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -298,6 +298,7 @@ in
>          ExecStart = "${cfg.package}/bin/celery --app paperless beat --loglevel INFO";
>          Restart = "on-failure";
>          LoadCredential = lib.optionalString (cfg.passwordFile != null) "PAPERLESS_ADMIN_PASSWORD:${cfg.passwordFile}";
> +        PrivateNetwork = lib.mkIf cfg.database.createLocally true;

I think it'd be clearer to just make it

```suggestion
        PrivateNetwork = cfg.database.createLocally; # defaultServiceConfig enables this by default, needs to be disabled for remote DBs
```
