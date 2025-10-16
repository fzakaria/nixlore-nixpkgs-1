From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qsv: enable all features, qsvlite: init
Date: Thu, 16 Oct 2025 16:41:48 +0000
Message-ID: <407590.rc2436692874@nixpkgs.nixlore.dev>
In-Reply-To: <407590.rc2436669865@nixpkgs.nixlore.dev>
References: <407590@nixpkgs.nixlore.dev> <407590.rc2436669865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407590#discussion_r2436692874
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
> @@ -7,14 +8,35 @@
> [...]
> +      "foreach"
> +      "geocode"
> +      "luau"
> +      "to"
> +    ]
> +    ++ lib.optional withPolars "polars"
> +    ++ lib.optional withPython "python"
> +    ++ lib.optional withUi "ui",

> This can be overrideAttred easily. 

I don't really understand how to do `overrideAttrs` in this case. Also `overrideAttrs` feels more like a hack, here I'm providing a proper interface.
