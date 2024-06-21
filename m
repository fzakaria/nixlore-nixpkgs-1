From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/regreet: use proper user in tmpfiles
Date: Fri, 21 Jun 2024 07:36:26 +0000
Message-ID: <284722.rc1648543707@nixpkgs.nixlore.dev>
In-Reply-To: <284722.patch.bc77f0e7194f@nixpkgs.nixlore.dev>
References: <284722@nixpkgs.nixlore.dev> <284722.patch.bc77f0e7194f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284722#discussion_r1648543707
X-GitHub-Login: h7x4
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

While the user `greeter` is always declared with a group when the greetd service is enabled, the same cannot be said for an arbitrary user configured in `services.greetd.settings.default_session.user`. Because of the type of `systemd.tmpfiles.settings.<name>.<name>.<name>.group` not allowing `null`, I think this should either be put behind `mkIf (users.users.${user}.group != "")` or just dropped altogether, leaving the default `"-"`.

I don't know this service well though, if there are any serious issues with the user missing a group it should probably have an assertion instead.
```suggestion
```
