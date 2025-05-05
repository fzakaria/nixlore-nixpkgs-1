From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Mon, 05 May 2025 12:31:28 +0000
Message-ID: <397658.rc2073352958@nixpkgs.nixlore.dev>
In-Reply-To: <397658.rc2066358392@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.rc2066358392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2073352958
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +    ''
> +    # C.f. upstream build-wheel CI job
> +    + ''
> +      python native/copy_sources.py
> +
> +      # native/compile_resources.py
> +      substituteInPlace src/fmpy/gui/__init__.py \
> +          --replace-fail "@QT6_LIBEXEC_DIR@" "${qt6.qtbase}/libexec/"

Moved to `postPatch` inline with the other substitution for now; a refactor to `postConfigure` breaks the build.
