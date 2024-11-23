From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix zug and lager builds on darwin
Date: Sat, 23 Nov 2024 11:32:37 +0000
Message-ID: <358399.rc1855176959@nixpkgs.nixlore.dev>
In-Reply-To: <358399.patch.708ef463a8a9@nixpkgs.nixlore.dev>
References: <358399@nixpkgs.nixlore.dev> <358399.patch.708ef463a8a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358399#discussion_r1855176959
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lager/package.nix b/pkgs/by-name/la/lager/package.nix
> @@ -29,7 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
>    cmakeFlags = [
>      "-Dlager_BUILD_EXAMPLES=OFF"
>    ];
> -
> +  preConfigure = [
> +    "rm BUILD"
> +  ];

```suggestion
  preConfigure = ''
    rm BUILD
  '';
```

Or `postPatch`?
