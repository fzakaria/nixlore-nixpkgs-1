From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Sat, 16 Nov 2024 17:27:53 +0000
Message-ID: <355010.rc1845120387@nixpkgs.nixlore.dev>
In-Reply-To: <355010.rc1845051756@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.rc1845051756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1845120387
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

I found my mistake... I am writing too much SQL along the lines of `x = ANY (...)`. There, I need to write `x <> ALL(...)` to reverse.

The equivalent here would be, pseudo: `(all (!extensionInstalled) [ "plv8" ])`.

!any here is good.
