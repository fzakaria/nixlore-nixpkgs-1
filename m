From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Mon, 05 May 2025 15:20:08 +0000
Message-ID: <397658.rc2073655930@nixpkgs.nixlore.dev>
In-Reply-To: <397658.rc2066366192@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.rc2066366192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2073655930
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +      sed --regexp-extended --in-place '/(.dll|.so|linux|.exe)/d' pyproject.toml
> +    ''
> +    + lib.optionalString (!enableRemoting) ''
> +      sed --regexp-extended --in-place '/(client_tcp|server_tcp)/d' pyproject.toml
> +    '';
> +
> +  # Don't run upstream build scripts as they are too specialized.
> +  # cvode is already built, so we only need to build native binaries.

We are not using a nixpkgs-provided setup-hook. Do we comment that we use the vendored Python-function instead, perhaps?
