From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprename: init at 20230429
Date: Wed, 03 Jan 2024 13:44:58 +0000
Message-ID: <277935.rc1440468573@nixpkgs.nixlore.dev>
In-Reply-To: <277935.rc1440439908@nixpkgs.nixlore.dev>
References: <277935@nixpkgs.nixlore.dev> <277935.rc1440439908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277935#discussion_r1440468573
X-GitHub-Login: quantenzitrone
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

We could, but when adding dependencies in future versions or if I missed something, the diff would be less readable.
While there is still discussion in RFC 166 on when lists should be expanded, I think 5 elements is more than enough.
