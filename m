From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parmetis: use github/KarypisLab/ParMETIS as source
Date: Mon, 22 Jul 2024 10:51:19 +0000
Message-ID: <329102.rc1686357462@nixpkgs.nixlore.dev>
In-Reply-To: <329102.rc1686236396@nixpkgs.nixlore.dev>
References: <329102@nixpkgs.nixlore.dev> <329102.rc1686236396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329102#discussion_r1686357462
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
> @@ -1,21 +1,25 @@
> [...]
> +    hash = "sha256-8tmiMbfPl/H+5ujJZjET6/bCQNQH08EYxVs2M9a+bl8=";
>    };
>  
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ mpi ];
>  
> +  enableParallelBuilding = true;
> +

unsure, when building without this commit:

```
$ time nix-build -A parmetis
nix-build -A parmetis  1.04s user 0.38s system 3% cpu 46.465 total
```


when building with this commit:
```
$ time nix-build -A parmetis
nix-build -A parmetis  1.09s user 0.36s system 13% cpu 11.118 total
```
