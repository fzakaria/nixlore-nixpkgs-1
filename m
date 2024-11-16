From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Sat, 16 Nov 2024 16:29:06 +0000
Message-ID: <355010.rc1845051756@nixpkgs.nixlore.dev>
In-Reply-To: <355010.patch.d370af0785e6@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.patch.d370af0785e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1845051756
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -630,7 +634,7 @@ in
>              PrivateTmp = true;
>              ProtectHome = true;
>              ProtectSystem = "strict";
> -            MemoryDenyWriteExecute = lib.mkDefault (cfg.settings.jit == "off");
> +            MemoryDenyWriteExecute = lib.mkDefault (cfg.settings.jit == "off" && (!any extensionInstalled [ "plv8" ]));

Is `!any` correct?

Shouldn't this be something like `!all`?

Not much difference with one extension only, yet ;)

(blocking)
