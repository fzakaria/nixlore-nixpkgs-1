From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soci: fix darwin build
Date: Fri, 22 Dec 2023 22:01:17 +0000
Message-ID: <275884.rc1435363384@nixpkgs.nixlore.dev>
In-Reply-To: <275884.patch.c1a504fbdb0f@nixpkgs.nixlore.dev>
References: <275884@nixpkgs.nixlore.dev> <275884.patch.c1a504fbdb0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275884#discussion_r1435363384
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/soci/default.nix b/pkgs/development/libraries/soci/default.nix
> @@ -1,12 +1,17 @@
> [...]
>  , boost
>  , lib, stdenv
>  }:
> -
> +let
> +  input_darwin_kerberos = builtins.attrValues {
> +    inherit (darwin.apple_sdk_11_0.frameworks) Kerberos;
> +  };

```suggestion
  inherit (darwin.apple_sdk_11_0.frameworks) Kerberos;
```
