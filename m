From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Mon, 05 May 2025 15:23:16 +0000
Message-ID: <397658.rc2073661020@nixpkgs.nixlore.dev>
In-Reply-To: <397658.rc2073540540@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.rc2073540540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2073661020
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,213 @@
> [...]
> +    ''
> +      substitute ${./libraries.py} ./src/fmpy/sundials/libraries.py \
> +          --subst-var-by cvode ${cvode}
> +      substituteInPlace src/fmpy/gui/__init__.py \
> +          --replace-fail "@QT6_LIBEXEC_DIR@" "${qt6.qtbase}/libexec/"
> +
> +      # Make forced includes of other systems' artifacts (otherwise vendored upstream from CI) optional instead.
> +      sed --in-place 's/force-include/sourced/g' pyproject.toml

Fixed locally during review: I was caught between pushes it seems. I don't want to put too much of a load on CI.
