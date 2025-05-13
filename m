From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: default withCoreText to true on darwin
Date: Tue, 13 May 2025 17:00:38 +0000
Message-ID: <406734.rc2087273559@nixpkgs.nixlore.dev>
In-Reply-To: <406734.rc2086891294@nixpkgs.nixlore.dev>
References: <406734@nixpkgs.nixlore.dev> <406734.rc2086891294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406734#discussion_r2087273559
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -93,10 +93,14 @@ buildPythonPackage rec {
> [...]
> -  '';
> +  preCheck =
> +    ''
> +      # Fontconfig wants to create a cache.
> +      export HOME=$TMPDIR
> +    ''
> +    + lib.optionalString stdenv.isDarwin ''
> +      export DYLD_LIBRARY_PATH="${harfbuzz.out}/lib:${pango.out}/lib:${glib.out}/lib:${fontconfig.lib}/lib:$DYLD_LIBRARY_PATH";

Narrowed down the issue. harfbuzz needs to be built with `withCoreText=true` on darwin.
