From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprename: init at 20230429
Date: Wed, 03 Jan 2024 13:14:21 +0000
Message-ID: <277935.rc1440439908@nixpkgs.nixlore.dev>
In-Reply-To: <277935.patch.934dd380bf23@nixpkgs.nixlore.dev>
References: <277935@nixpkgs.nixlore.dev> <277935.patch.934dd380bf23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277935#discussion_r1440439908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gprename/package.nix b/pkgs/by-name/gp/gprename/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +        lib.makeSearchPath "/lib/girepository-1.0" [
> +          gtk3
> +          pango.out
> +          harfbuzz
> +          gdk-pixbuf
> +          at-spi2-atk
> +        ]
> +      }

```suggestion
      --set PERL5LIB ${
        perlPackages.makeFullPerlPath (with perlPackages; [ Pango Glib Gtk3 LocaleGettext libintl-perl ])} \
      --prefix GI_TYPELIB_PATH : ${lib.makeSearchPath "/lib/girepository-1.0" [ gtk3 pango.out harfbuzz gdk-pixbuf at-spi2-atk ]}
```
we can write that a lot more compact
