From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Mon, 05 May 2025 12:23:12 +0000
Message-ID: <397658.rc2073341245@nixpkgs.nixlore.dev>
In-Reply-To: <397658.rc2066391380@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.rc2066391380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2073341245
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +      sed --regexp-extended --in-place '/(.dll|.dylib|.exe)/d' pyproject.toml
> +    ''
> +    + lib.optionalString stdenv.isDarwin ''
> +      sed --regexp-extended --in-place '/(.dll|.so|linux|.exe)/d' pyproject.toml
> +    ''
> +    + lib.optionalString (!enableRemoting) ''
> +      sed --regexp-extended --in-place '/(client_tcp|server_tcp)/d' pyproject.toml
> +    '';

I agree: upstream should probably use some directive that isn't a force-include. Do we want to handle this for this PR, or wait for an eventual next release that incorporate such changes, before merge?
