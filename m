From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_benchexec:_3.21_=E2=86=92_3.27?=
Date: Sun, 19 Jan 2025 17:19:42 +0000
Message-ID: <374278.rc1921597630@nixpkgs.nixlore.dev>
In-Reply-To: <374278.rc1921571151@nixpkgs.nixlore.dev>
References: <374278@nixpkgs.nixlore.dev> <374278.rc1921571151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374278#discussion_r1921597630
X-GitHub-Login: lorenzleutgeb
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

If they change the version requirement and/or build system, and BenchExec can be built even with the replacement not being successful, I'd rather get a warning, rather than a failure. In some sense it would be an unnecessary failure. The build would just fail because some string cannot be replaced in a file, not because BenchExec actually failed to build. If the replacement is crucial, and without it the build actually fails, we find out very soon after, and if even that is not enough, there's a version test that is relatively cheap also, which would catch actual build failure just another bit later in the process.

So, I wanted to be lax, because there are more, better, verification mechanisms in place.

However, if this turns out to block the PR, I am happy to go with failure.
