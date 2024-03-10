From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frequest: init at 1.2a
Date: Sun, 10 Mar 2024 22:14:30 +0000
Message-ID: <277814.rc1518994886@nixpkgs.nixlore.dev>
In-Reply-To: <277814.rc1518961773@nixpkgs.nixlore.dev>
References: <277814@nixpkgs.nixlore.dev> <277814.rc1518961773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277814#discussion_r1518994886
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

@doronbehar , it's a very good point. Usually when I package something, I package it for the platform I use the most. I don't feel comfortable adding more platforms unless I actually look into them because of the small things that might not work correctly (for example runtime errors on different platforms).

Seems that it _kind of_ works on Mac, but it expects a mutable directory in which to work. I wonder why it doesn't fail as such on Linux, there it seems to take the current directory instead.

I'd probably need to write some kind of wrapper script for darwin. 🤔

https://github.com/NixOS/nixpkgs/assets/21236836/0703b122-f19f-46ba-a3f7-f7540b47f338
