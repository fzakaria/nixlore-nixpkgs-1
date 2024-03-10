From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frequest: init at 1.2a
Date: Sun, 10 Mar 2024 22:26:09 +0000
Message-ID: <277814.rc1518996747@nixpkgs.nixlore.dev>
In-Reply-To: <277814.rc1518961773@nixpkgs.nixlore.dev>
References: <277814@nixpkgs.nixlore.dev> <277814.rc1518961773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277814#discussion_r1518996747
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frequest/package.nix b/pkgs/by-name/fr/frequest/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "A fast, lightweight and opensource desktop application to make HTTP(s) requests";
> +    homepage = "https://fabiobento512.github.io/FRequest";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ eliandoran ];
> +    platforms = [ "x86_64-linux" ];

@doronbehar , I would prefer not to block the merging of the PR until we manage to get darwin support.
I'll most likely have to see with the upstream developer if we can add some kind of environment variable to change the path to the configuration files, or simply apply some patch. I think `~/.config/frequest` would be a more suitable location for the configuration files than the current working directory.

I've changed the platform to `linux` for now.
