From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] primecount, primesieve: refactor
Date: Mon, 11 Mar 2024 13:00:28 +0000
Message-ID: <294869.rc1519677888@nixpkgs.nixlore.dev>
In-Reply-To: <294869.patch.4014f7225754@nixpkgs.nixlore.dev>
References: <294869@nixpkgs.nixlore.dev> <294869.patch.4014f7225754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294869#discussion_r1519677888
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/primecount/package.nix b/pkgs/by-name/pr/primecount/package.nix
> @@ -1,21 +1,26 @@
> [...]
> +    rev = "v${finalAttrs.version}";
>      hash = "sha256-z7sHGR6zZSTV1PbL0WPGHf52CYQ572KC1yznCuIEJbQ=";
>    };
>  
> +  # Paranoia with some recent Darwin+CMake incidents on split output
> +  outputs = if stdenv.isDarwin
> +            then [ "out" ]
> +            else [ "out" "dev" "lib" "man" ];

```suggestion
  outputs = [ "out" "dev" "lib" "man" ];
```
