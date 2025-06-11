From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yamlfmt: 0.16.0 -> 0.17.0
Date: Wed, 11 Jun 2025 13:31:16 +0000
Message-ID: <414143.rc2140143720@nixpkgs.nixlore.dev>
In-Reply-To: <414143.patch.a946db037c53@nixpkgs.nixlore.dev>
References: <414143@nixpkgs.nixlore.dev> <414143.patch.a946db037c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414143#discussion_r2140143720
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yamlfmt/package.nix b/pkgs/by-name/ya/yamlfmt/package.nix
> @@ -6,36 +6,38 @@
> [...]
>      "-w"
> -    "-X=main.version=${version}"
> -    "-X=main.commit=${src.rev}"
> +    "-X=main.version=${finalAttrs.version}"
> +    "-X=main.commit=${finalAttrs.src.rev}"
>    ];
>  
> +  checkFlags = [ "-run=!S/TestNodeRoundtrip" ]; # OOPS: 46 passed, 1 FAILED

```suggestion
  # Test failure in vendored yaml package, see:
  # https://github.com/google/yamlfmt/issues/256
  checkFlags = [ "-run=!S/TestNodeRoundtrip" ];
```
