From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: init at 5.0.0
Date: Sun, 22 Dec 2024 17:54:48 +0000
Message-ID: <309642.rc1895009481@nixpkgs.nixlore.dev>
In-Reply-To: <309642.rc1895001662@nixpkgs.nixlore.dev>
References: <309642@nixpkgs.nixlore.dev> <309642.rc1895001662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309642#discussion_r1895009481
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tractor/package.nix b/pkgs/by-name/tr/tractor/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p "$out/share/glib-2.0/schemas"
> +    cp "$src/src/tractor/tractor.gschema.xml" "$out/share/glib-2.0/schemas"
> +
> +    substituteInPlace "$out/share/glib-2.0/schemas/tractor.gschema.xml" --replace-fail '/usr/bin/obfs4proxy' '${obfs4}/bin/lyrebird'
> +    substituteInPlace "$out/share/glib-2.0/schemas/tractor.gschema.xml" --replace-fail '/usr/bin/snowflake-client' '${snowflake}/bin/client'
> +    substituteInPlace "$out/share/glib-2.0/schemas/tractor.gschema.xml" --replace-fail '/usr/bin/conjure-client' 'none'

> > I think it might be better to package the transport plugins separately
> 
> Would be great to package conjure separately, but adding `withConjure ? false` is good enough for now

Are there any examples for using `lib.optional` in the scripts? I want to skip the string replaces.
