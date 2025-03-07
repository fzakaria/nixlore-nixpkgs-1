From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mujoco: 3.2.7 -> 3.3.0
Date: Fri, 07 Mar 2025 00:20:31 +0000
Message-ID: <387752.rc1984226220@nixpkgs.nixlore.dev>
In-Reply-To: <387752.patch.ccfa640cc5a3@nixpkgs.nixlore.dev>
References: <387752@nixpkgs.nixlore.dev> <387752.patch.ccfa640cc5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387752#discussion_r1984226220
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
> @@ -76,42 +76,42 @@ let
> [...]
> -    sdflib = stdenv.mkDerivation rec {
> +    sdflib = stdenv.mkDerivation (finalAttrs: {
>        name = "SdfLib";
>  
>        src = fetchFromGitHub {
>          owner = "UPC-ViRVIG";
> -        repo = name;
> +        repo = finalAttrs.name;

```suggestion
        repo = "SdfLib";
```
