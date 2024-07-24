From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parmetis: use github/KarypisLab/ParMETIS as source
Date: Wed, 24 Jul 2024 05:51:29 +0000
Message-ID: <329102.rc1689175243@nixpkgs.nixlore.dev>
In-Reply-To: <329102.rc1686236396@nixpkgs.nixlore.dev>
References: <329102@nixpkgs.nixlore.dev> <329102.rc1686236396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329102#discussion_r1689175243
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

```
error: builder for '/nix/store/br8kfshh9y3jgkx7gw5f2rkx3392nzwr-parmetis-4.0.3.drv' failed with exit code 1;
       last 10 log lines:
       > -- Looking for execinfo.h - found
       > -- Looking for getline
       > -- Looking for getline - found
       > -- checking for thread-local storage - found
       > -- Configuring done (3.2s)
       > -- Generating done (0.0s)
       > -- Build files have been written to: /build/parmetis-4.0.3/build/Linux-x86_64
       > Running phase: buildPhase
       > build flags: -j12
       > ninja: error: loading 'build.ninja': No such file or directory
       For full logs, run 'nix log /nix/store/br8kfshh9y3jgkx7gw5f2rkx3392nzwr-parmetis-4.0.3.drv'.
nix-build -A parmetis  1.05s user 0.42s system 27% cpu 5.408 total
```
