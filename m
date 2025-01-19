From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_benchexec:_3.21_=E2=86=92_3.27?=
Date: Sun, 19 Jan 2025 14:47:12 +0000
Message-ID: <374278.rc1921571151@nixpkgs.nixlore.dev>
In-Reply-To: <374278.patch.29e175caa746@nixpkgs.nixlore.dev>
References: <374278@nixpkgs.nixlore.dev> <374278.patch.29e175caa746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374278#discussion_r1921571151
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

Suggestion: I think this should be `replace-fail` to let us know when this can be removed if the project moves to a different build system, updates this line themselves, etc. Is there a reason you used "only" `replace-warn`?

```suggestion
      --replace-fail 'setuptools ==' 'setuptools >='
```
