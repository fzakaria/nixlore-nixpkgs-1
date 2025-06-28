From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: drop mailerUseSendmail option and use PROTOCOL as an indication instead
Date: Sat, 28 Jun 2025 09:18:33 +0000
Message-ID: <384582.rc2173183656@nixpkgs.nixlore.dev>
In-Reply-To: <384582.rc2169417183@nixpkgs.nixlore.dev>
References: <384582@nixpkgs.nixlore.dev> <384582.rc2169417183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384582#discussion_r2173183656
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -884,18 +877,18 @@ in
> [...]
> +        NoNewPrivileges = !useSendmail;
>          # Sandboxing
>          ProtectSystem = "strict";
>          ProtectHome = true;
>          PrivateTmp = true;
> -        PrivateDevices = true;
> -        PrivateUsers = optional (!cfg.mailerUseSendmail) true;
> +        PrivateDevices = !useSendmail;

This variant?
```
  PrivateDevices = ++ optional (config.services.nullmailer.enable && config.services.nullmailer.setSendmail);
```
