From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/regreet: use proper user in tmpfiles
Date: Fri, 21 Jun 2024 09:14:51 +0000
Message-ID: <284722.rc1648667421@nixpkgs.nixlore.dev>
In-Reply-To: <284722.rc1648543707@nixpkgs.nixlore.dev>
References: <284722@nixpkgs.nixlore.dev> <284722.rc1648543707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284722#discussion_r1648667421
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -79,9 +79,11 @@ in
> [...]
>      systemd.tmpfiles.settings."10-regreet" = let
> +      user = config.services.greetd.settings.default_session.user;
> +
>        defaultConfig = {
> -        user = "greeter";
> -        group = config.users.users.${config.services.greetd.settings.default_session.user}.group;
> +        inherit user;
> +        group = config.users.users.${user}.group;

Thank you, I've added an assertion for the user and an if/else for the group.
Also rebased and formatted with nixfmt-rfc-style.
