From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_benchexec:_3.21_=E2=86=92_3.27?=
Date: Sun, 19 Jan 2025 17:35:01 +0000
Message-ID: <374278.rc1921599972@nixpkgs.nixlore.dev>
In-Reply-To: <374278.rc1921571151@nixpkgs.nixlore.dev>
References: <374278@nixpkgs.nixlore.dev> <374278.rc1921571151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374278#discussion_r1921599972
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/benchexec/package.nix b/pkgs/by-name/be/benchexec/package.nix
> @@ -9,17 +9,22 @@
> [...]
> +    hash = "sha256-lokz7klAQAascij0T/T43/PrbMh6ZUAvFnIqg13pVUk=";
>    };
>  
>    pyproject = true;
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-warn 'setuptools ==' 'setuptools >='

It is a question between convenience and precision, I would say. It is convenient to have it as `-warn`, and it will force us to fix the package immediately when it fails to perform the replacement.

Your arguments are good enough for me. Not sure what the generally preferred option for nixpkgs would be in this case. We can leave this conversation open and someone might chime in.
