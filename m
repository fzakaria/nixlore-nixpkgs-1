From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Sat, 16 Nov 2024 16:36:21 +0000
Message-ID: <355010.rc1845060386@nixpkgs.nixlore.dev>
In-Reply-To: <355010.rc1845051756@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.rc1845051756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1845060386
X-GitHub-Login: Ma27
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

I think `any` is correct here. Let's see we have another extension `bar` that also breaks with `MemoryDenyWriteExecute`: then we want this to be false if _at least_ one of the extensions (`plv8` or `bar`) is installed, not if all of them are installed.
