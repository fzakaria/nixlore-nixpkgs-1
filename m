From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: init at 469d
Date: Sun, 03 Mar 2024 07:08:46 +0000
Message-ID: <292888.rc1510199305@nixpkgs.nixlore.dev>
In-Reply-To: <292888.rc1510160446@nixpkgs.nixlore.dev>
References: <292888@nixpkgs.nixlore.dev> <292888.rc1510160446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292888#discussion_r1510199305
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    };
> +
> +    buildInputs = [
> +      innoextract
> +    ];
> +
> +    unpackPhase = ''
> +      innoextract --extract --exclude-temp "$src"

@Atemu , it's a good point.
Actually I tried to use the `gog-unpack` set up hook from @peterhoeg .

The problem is that the script also does a:

```sh
find . -depth -print -execdir rename -f 'y/A-Z/a-z/' '{}' \;
```

This renames all the case sensitive directories such as `System` ,`Textures` to `system`, `textures`. Theoretically I could account for that when copying the files, but it felt like a hack. Not sure why the gog hook does that.
