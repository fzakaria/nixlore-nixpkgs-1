From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Sun, 04 Aug 2024 13:38:31 +0000
Message-ID: <332229.rc1703205240@nixpkgs.nixlore.dev>
In-Reply-To: <332229.patch.9b47cd16eaba@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev> <332229.patch.9b47cd16eaba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#discussion_r1703205240
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -159,116 +168,198 @@ let
> [...]
> +
> +      mkdir -p $out/bin $out/share
> +
> +      cp -a opt/* $out/share
> +      cp -a usr/share/* $out/share
> +
> +      substituteInPlace $out/share/google/$appname/google-$appname \
> +        --replace 'CHROME_WRAPPER' 'WRAPPER'

`substituteInPlace` `--replace` flag is deprecated.
