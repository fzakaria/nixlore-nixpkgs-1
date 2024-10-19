From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdfarranger: Add macOS support
Date: Sat, 19 Oct 2024 19:37:02 +0000
Message-ID: <349832.rc1807459998@nixpkgs.nixlore.dev>
In-Reply-To: <349832.patch.89e25822d8c7@nixpkgs.nixlore.dev>
References: <349832@nixpkgs.nixlore.dev> <349832.patch.89e25822d8c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349832#discussion_r1807459998
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfarranger/package.nix b/pkgs/by-name/pd/pdfarranger/package.nix
> @@ -20,7 +21,18 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      pkgs.gettext
> +    ];
> +
> +  patchPhase =
> +    ''''
> +    + lib.optionals pkgs.stdenv.isDarwin ''
> +      LINTL="${lib.getLib pkgs.gettext}/lib/libintl.8.dylib"
> +      sed -i "s@return 'libintl.8.dylib'@return '$LINTL'@" pdfarranger/pdfarranger.py

please use `substituteInPlace --replace-fail` or a patch instead. If the code you are patching changes, sed will silently do nothing and linux people will not notice the breakage.
