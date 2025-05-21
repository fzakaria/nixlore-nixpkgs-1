From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: 3.80.1 -> 4.16.0
Date: Wed, 21 May 2025 18:14:21 +0000
Message-ID: <377334.rc2100899794@nixpkgs.nixlore.dev>
In-Reply-To: <377334.rc2100758733@nixpkgs.nixlore.dev>
References: <377334@nixpkgs.nixlore.dev> <377334.rc2100758733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377334#discussion_r2100899794
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -11,23 +11,34 @@
> [...]
> +      postPatch
> +      ;
> +    hash = "sha256-msIXeN8t8Dm3RUkw4woZIMn7wXxw/0jVl8oFmkPJbrA=";
>    };
>  
> +  postPatch = ''
> +    sed -i 's/9\.12\.0/9.15.9/g' package.json
> +  '';

You can also use `pnpm_9.version` or [remove the packageManager field](https://github.com/NixOS/nixpkgs/blob/be469297fff2fc9060923f8e2e0db9f4e348247c/pkgs/by-name/in/insulator2/package.nix#L44)
