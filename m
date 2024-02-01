From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji-color,openmoji-black: 14.0.0 -> 15.0.0
Date: Thu, 01 Feb 2024 20:36:36 +0000
Message-ID: <275871.rc1475119115@nixpkgs.nixlore.dev>
In-Reply-To: <275871.patch.d7fb81506f35@nixpkgs.nixlore.dev>
References: <275871@nixpkgs.nixlore.dev> <275871.patch.d7fb81506f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275871#discussion_r1475119115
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

```
error: The ‘env’ attribute set can only contain derivation, string, boolean or integer attributes. The ‘maximumColorVersions’ attribute is of type list.
```
