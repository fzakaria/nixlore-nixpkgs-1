From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Tue, 29 Apr 2025 13:32:20 +0000
Message-ID: <397658.rc2066437046@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2066437046
X-GitHub-Login: doronbehar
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

Not to mention they hard-code these sundials paths... Why do they do it?
