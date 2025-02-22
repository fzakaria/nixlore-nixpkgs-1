From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 8.0.8 -> 9.0.0
Date: Sat, 22 Feb 2025 21:09:17 +0000
Message-ID: <384150.rc1966601566@nixpkgs.nixlore.dev>
In-Reply-To: <384150.patch.c60228ad1c0c@nixpkgs.nixlore.dev>
References: <384150@nixpkgs.nixlore.dev> <384150.patch.c60228ad1c0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384150#discussion_r1966601566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -173,6 +178,10 @@ stdenv.mkDerivation rec {
>      unixODBC
>      libdeflate
>      opencascade-occt
> +    protobuf
> +
> +    # This would otherwise cause a linking requirement for mbedtls.
> +    ( nng.override { mbedtlsSupport = false; } )

```suggestion
    (nng.override { mbedtlsSupport = false; })
```
