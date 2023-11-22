From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simp_le: 0.17.0 -> 0.20.0
Date: Wed, 22 Nov 2023 13:59:04 +0000
Message-ID: <266533.rc1402105778@nixpkgs.nixlore.dev>
In-Reply-To: <266533.patch.dcbf69fd20b6@nixpkgs.nixlore.dev>
References: <266533@nixpkgs.nixlore.dev> <266533.patch.dcbf69fd20b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266533#discussion_r1402105778
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/simp_le/default.nix b/pkgs/tools/admin/simp_le/default.nix
> @@ -17,10 +18,13 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    runHook preCheck
>      $out/bin/simp_le --test
> +    runHook postCheck
>    '';
>  
> -  propagatedBuildInputs = with python3Packages; [ acme setuptools-scm josepy idna ];
> +
> +  propagatedBuildInputs = with python3Packages; [ acme setuptools-scm josepy idna setuptools ];

Please move setuptools into nativeBuildInputs, unless simp_le imports `pkg_resources`.
