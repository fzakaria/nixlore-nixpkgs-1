From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Mon, 05 May 2025 12:17:40 +0000
Message-ID: <397658.rc2073333274@nixpkgs.nixlore.dev>
In-Reply-To: <397658.rc2066437046@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.rc2066437046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2073333274
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +
> +  postPatch =
> +    ''
> +      substitute ${./libraries.py} ./src/fmpy/sundials/libraries.py \
> +          --subst-var-by cvode ${cvode}
> +
> +      # Sundials are provided outside of this package
> +      sed --regexp-extended --in-place '/(sundials_)/d' pyproject.toml

The only blessed installation method is pip, and I surmise everything is vendored for sake of convenience.
