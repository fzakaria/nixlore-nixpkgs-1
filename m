From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greetd: create cache dir for tuigreet
Date: Tue, 19 Dec 2023 00:32:53 +0000
Message-ID: <268497.rc1430781526@nixpkgs.nixlore.dev>
In-Reply-To: <268497.patch.3e4e76e6769b@nixpkgs.nixlore.dev>
References: <268497@nixpkgs.nixlore.dev> <268497.patch.3e4e76e6769b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268497#discussion_r1430781526
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
> @@ -102,12 +102,18 @@ in
>  
>      systemd.defaultUnit = "graphical.target";
>  
> +    # Create directories potentially required by supported greeters
> +    # See https://github.com/NixOS/nixpkgs/issues/248323
> +    systemd.tmpfiles.rules = [
> +      "d '/var/cache/tuigreet' - greeter greeter - -"

It might also be good to use `750` instead of `755` for the directory's permissions, idk
