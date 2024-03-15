From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji-color,openmoji-black: 14.0.0 -> 15.0.0
Date: Fri, 15 Mar 2024 08:19:37 +0000
Message-ID: <275871.rc1525901118@nixpkgs.nixlore.dev>
In-Reply-To: <275871.rc1475119115@nixpkgs.nixlore.dev>
References: <275871@nixpkgs.nixlore.dev> <275871.rc1475119115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275871#discussion_r1525901118
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -1,93 +1,83 @@
> [...]
> +    methods_black = builtins.filter (m: builtins.elem m fontFormats) methods.black;
> +    methods_color = builtins.filter (m: builtins.elem m fontFormats) methods.color;
> +    saturations = lib.optional (methods_black != [ ]) "black" ++ lib.optional (methods_color != [ ]) "color";
> +    maximumColorVersions = lib.optionals (buildMaximumColorFonts != false) (
> +      lib.optional (builtins.elem "glyf_colr_0" fontFormats) "0"
> +      ++ lib.optional (builtins.elem "glyf_colr_1" fontFormats) "1"
> +    );
> +  };

Sorry again, I believe I made a mistake in suggesting `env`. I had a look at the builder code and I found that top-level attributes are indeed the right way to pass structured data to the shell[^1], while `env` is specifically for plain environment variables, so your first iteration was totally fine. I'll revert to that commit and merge in a while.

[^1]: using [`__structuredAttrs`](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-structuredAttrs) if the array elements cannot be escaped, but that is not the case here
