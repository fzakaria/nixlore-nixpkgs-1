From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poke: 3.2 -> 4.0
Date: Sat, 20 Apr 2024 14:33:15 +0000
Message-ID: <300595.rc1573303814@nixpkgs.nixlore.dev>
In-Reply-To: <300595.patch.16986ab608d6@nixpkgs.nixlore.dev>
References: <300595@nixpkgs.nixlore.dev> <300595.patch.16986ab608d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300595#discussion_r1573303814
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -40,53 +38,33 @@ in stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    enableParallelBuilding = true;
>  
> -  doCheck = !isCross;
> -  nativeCheckInputs = lib.optionals (!isCross) [ dejagnu ];
> +  doCheck = true;
> +  nativeCheckInputs = lib.optionals finalAttrs.finalPackage.doCheck [ dejagnu ];

```suggestion
  nativeCheckInputs = [ dejagnu ];
```

If we don't do check, then no `nativeCheckInputs`
