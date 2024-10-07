From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octosuite: 3.1.0 -> 3.1.1
Date: Mon, 07 Oct 2024 18:03:57 +0000
Message-ID: <347083.rc1790661900@nixpkgs.nixlore.dev>
In-Reply-To: <347083.patch.673974179183@nixpkgs.nixlore.dev>
References: <347083@nixpkgs.nixlore.dev> <347083.patch.673974179183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347083#discussion_r1790661900
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/octosuite/default.nix b/pkgs/tools/security/octosuite/default.nix
> @@ -5,23 +5,28 @@
> [...]
>    };
>  
>    postPatch = ''
>      # pyreadline3 is Windows-only
> -    substituteInPlace setup.py \
> -      --replace ', "pyreadline3"' ""
> +    substituteInPlace pyproject.toml \
> +      --replace '"pyreadline3",' ""

```suggestion
      --replace-fail '"pyreadline3",' ""
```
