From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frequest: init at 1.2a
Date: Sun, 10 Mar 2024 21:57:19 +0000
Message-ID: <277814.rc1518992210@nixpkgs.nixlore.dev>
In-Reply-To: <277814.rc1518962549@nixpkgs.nixlore.dev>
References: <277814@nixpkgs.nixlore.dev> <277814.rc1518962549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277814#discussion_r1518992210
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frequest/package.nix b/pkgs/by-name/fr/frequest/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  inherit version;
> +
> +  srcs = [
> +    src
> +    commonLibsSrc
> +    commonUtilsSrc
> +  ];
> +  sourceRoot = src.name;

@doronbehar , I've added a comment to explain it a bit, hope it's clear.
There's not much magic in the implementation, the upstream simply depends on `../CommonsLibs` and `../CommonUtils`. That's why the `name` of the `srcs` and the `sourceRoot` are critical to this package.
