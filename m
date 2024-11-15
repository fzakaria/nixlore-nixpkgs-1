From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: fix coturn configuration
Date: Fri, 15 Nov 2024 20:10:11 +0000
Message-ID: <356267.rc1844409477@nixpkgs.nixlore.dev>
In-Reply-To: <356267.patch.4b8fee227424@nixpkgs.nixlore.dev>
References: <356267@nixpkgs.nixlore.dev> <356267.patch.4b8fee227424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356267#discussion_r1844409477
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/coturn.nix b/nixos/modules/services/networking/netbird/coturn.nix
> @@ -131,8 +131,8 @@ in
>                ${getExe pkgs.replace-secret} @password@ ${cfg.passwordFile} /run/coturn/turnserver.cfg
>              '')
>              + (optionalString cfg.useAcmeCertificates ''
> -              ${getExe pkgs.replace-secret} @cert@ "$CREDENTIALS_DIRECTORY/cert.pem" /run/coturn/turnserver.cfg
> -              ${getExe pkgs.replace-secret} @pkey@ "$CREDENTIALS_DIRECTORY/pkey.pem" /run/coturn/turnserver.cfg
> +              ${getExe pkgs.replace-secret} @cert@ <(echo -n "$CREDENTIALS_DIRECTORY/cert.pem") /run/coturn/turnserver.cfg

I don't like this syntax, but as replace-secret package is only one thing that intended to perform this replacement (because `substituteInPlace` is not packaged separately), I did it like that.
