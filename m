From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greetd: create cache dir for tuigreet
Date: Tue, 19 Dec 2023 06:32:03 +0000
Message-ID: <268497.rc1430976827@nixpkgs.nixlore.dev>
In-Reply-To: <268497.rc1430779938@nixpkgs.nixlore.dev>
References: <268497@nixpkgs.nixlore.dev> <268497.rc1430779938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268497#discussion_r1430976827
X-GitHub-Login: katexochen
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

I'm aware of this, but so does the rest of the module, see https://github.com/katexochen/nixpkgs/blob/3e4e76e6769bab6fa7f1f6f9d63967147e701ac8/nixos/modules/services/display-managers/greetd.nix#L111-L116
