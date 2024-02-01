From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji-color,openmoji-black: 14.0.0 -> 15.0.0
Date: Thu, 01 Feb 2024 12:45:06 +0000
Message-ID: <275871.rc1474406284@nixpkgs.nixlore.dev>
In-Reply-To: <275871.rc1474405751@nixpkgs.nixlore.dev>
References: <275871@nixpkgs.nixlore.dev> <275871.rc1474405751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275871#discussion_r1474406284
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -1,93 +1,81 @@
> [...]
> -      --replace "require('glob').sync" "require('glob').globSync"
> +  methods_black = builtins.filter (m: builtins.elem m fontFormats) methods.black;
> +  methods_color = builtins.filter (m: builtins.elem m fontFormats) methods.color;
> +  saturations = lib.optional (methods_black != [ ]) "black" ++ lib.optional (methods_color != [ ]) "color";
> +  maximumColorVersions = lib.optionals (buildMaximumColorFonts != false) (
> +    lib.optional (builtins.elem "glyf_colr_0" fontFormats) "0"
> +    ++ lib.optional (builtins.elem "glyf_colr_1" fontFormats) "1"
> +  );

or outside of the callPackage attrset in a let block if they are not used directly in the script
