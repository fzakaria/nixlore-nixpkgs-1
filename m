From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simp_le: 0.17.0 -> 0.20.0
Date: Wed, 22 Nov 2023 22:56:11 +0000
Message-ID: <266533.rc1402781158@nixpkgs.nixlore.dev>
In-Reply-To: <266533.patch.dcbf69fd20b6@nixpkgs.nixlore.dev>
References: <266533@nixpkgs.nixlore.dev> <266533.patch.dcbf69fd20b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266533#discussion_r1402781158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/simp_le/default.nix b/pkgs/tools/admin/simp_le/default.nix
> @@ -17,12 +18,13 @@ python3Packages.buildPythonApplication rec {
> [...]
>      $out/bin/simp_le --test
> +    runHook postCheck
>    '';
>  
> -  propagatedBuildInputs = with python3Packages; [ acme setuptools-scm josepy idna ];
> -
> -  nativeCheckInputs = with python3Packages; [ mock ];
> +  # both setuptools-scm with pkg_resources and mock are runtime dependencies

pkg_resources is part of just setuptools.
