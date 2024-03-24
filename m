From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: fix blasSupport
Date: Sun, 24 Mar 2024 08:21:55 +0000
Message-ID: <298567.rc1536764881@nixpkgs.nixlore.dev>
In-Reply-To: <298567.patch.a2529c11a5db@nixpkgs.nixlore.dev>
References: <298567@nixpkgs.nixlore.dev> <298567.patch.a2529c11a5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298567#discussion_r1536764881
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -94,6 +96,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      ++ optionals mpiSupport mpi
>      ++ optionals openclSupport [ clblast ]
>      ++ optionals rocmSupport rocmBuildInputs
> +    ++ optional blasSupport openblas.dev

Let's use `optionals` here.

It's true, it's opinionated. But `optional` vs `optionals` is always an issue for newcomers.

`optional` implicitly wrap the value in a list, while `optionals` doesn't. `optionals` have a lower cognitive load than `optional`, and I think that we should use it here.

```suggestion
    ++ optionals blasSupport [ openblas.dev ]
```

Another thing: I also notice that the derivation `mpi` (line 96) should also be written `[ mpi ]`.
