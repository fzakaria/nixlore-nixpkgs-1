From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] Shim-based ISO image for Secure Boot
Date: Sat, 16 Dec 2023 16:30:43 +0000
Message-ID: <273567.rc1428854897@nixpkgs.nixlore.dev>
In-Reply-To: <273567.patch.e0f35d2ca5a1@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev> <273567.patch.e0f35d2ca5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567#discussion_r1428854897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/shim/default.nix b/pkgs/tools/misc/shim/default.nix
> @@ -24,11 +25,20 @@ in stdenv.mkDerivation rec {
>  
>    buildInputs = [ elfutils ];
>  
> -  env.NIX_CFLAGS_COMPILE = toString [ "-I${toString elfutils.dev}/include" ];
> +  env.NIX_CFLAGS_COMPILE = toString ([
> +    "-I${toString elfutils.dev}/include"

```suggestion
    "-I${elfutils.dev}/include"
```
Isn't this just working like this?
