From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sddm-sugar-dark: init at 1.2
Date: Mon, 10 Jun 2024 21:08:44 +0000
Message-ID: <298921.rc1633830559@nixpkgs.nixlore.dev>
In-Reply-To: <298921.rc1633327813@nixpkgs.nixlore.dev>
References: <298921@nixpkgs.nixlore.dev> <298921.rc1633327813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298921#discussion_r1633830559
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sddm-sugar-dark/default.nix b/pkgs/data/themes/sddm-sugar-dark/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    let
> +      configFile = iniFormat.generate "" { General = themeConfig; };
> +    in
> +    ''
> +      mkdir -p ${basePath}
> +      cp -r $src/* ${basePath}
> +    '' + lib.optionalString (themeConfig != null) ''
> +      ln -sf ${configFile} ${basePath}/"theme.conf.user"

I moved the base path into a narrower scope but I don't think getting rid of it is a good idea. There's just no point in spelling out the same path 3 times. If the path is ever changed we'd have to change 3 lines instead of one.
