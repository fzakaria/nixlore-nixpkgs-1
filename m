From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Fri, 20 Sep 2024 07:56:03 +0000
Message-ID: <341087.rc1768161511@nixpkgs.nixlore.dev>
In-Reply-To: <341087.patch.da83922fdd04@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev> <341087.patch.da83922fdd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#discussion_r1768161511
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -1,67 +1,115 @@
> [...]
> +    ]
> +    ++ lib.optionals (enableAll || buildCDs) [
> +      mtools
> +    ]
> +    ++ lib.optionals (hasI686 || hasX86_64) [ nasm ];
>  
> -  outputs = [ "out" "doc" "dev" "man" ];
> +  outputs = [

The order is relevant. Now, `dev` is the default attribute.

```suggestion
  outputs = [
    out
```
