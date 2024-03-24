From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: fix blasSupport
Date: Sun, 24 Mar 2024 10:12:36 +0000
Message-ID: <298567.rc1536782161@nixpkgs.nixlore.dev>
In-Reply-To: <298567.patch.a2529c11a5db@nixpkgs.nixlore.dev>
References: <298567@nixpkgs.nixlore.dev> <298567.patch.a2529c11a5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298567#discussion_r1536782161
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -91,9 +93,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = optionals effectiveStdenv.isDarwin darwinBuildInputs
>      ++ optionals cudaSupport cudaBuildInputs
> -    ++ optionals mpiSupport mpi
> +    ++ optionals mpiSupport [ mpi ]
>      ++ optionals openclSupport [ clblast ]
>      ++ optionals rocmSupport rocmBuildInputs
> +    ++ optionals blasSupport [ openblas.dev ]

```suggestion
    ++ optionals blasSupport [ openblas ]
```
why is this `dev` need to link to the libraries too.
