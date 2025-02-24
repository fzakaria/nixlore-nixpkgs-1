From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripes: fix build on darwin, move to by-name
Date: Mon, 24 Feb 2025 21:08:58 +0000
Message-ID: <384821.rc1968421097@nixpkgs.nixlore.dev>
In-Reply-To: <384821.patch.46b44ca27054@nixpkgs.nixlore.dev>
References: <384821@nixpkgs.nixlore.dev> <384821.patch.46b44ca27054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384821#discussion_r1968421097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ripes/package.nix b/pkgs/by-name/ri/ripes/package.nix
> @@ -25,17 +22,26 @@ stdenv.mkDerivation rec {
>      hash = "sha256-aNJTM/s4GNhWVXQxK1R/rIN/NmeKglibQZMh8ENjIzo=";
>    };
>  
> +  # Fixes the following error during build
> +  # /tmp/nix-build-ripes-2.2.6-unstable-2024-04-04.drv-0/source/external/VSRTL/external/cereal/include/cereal/external/rapidjson/document.h:319:82: error: cannot assign to non-static data member 'length' with const-qualified type 'const SizeType' (aka 'const unsigned int')

```suggestion
  # external/VSRTL/external/cereal/include/cereal/external/rapidjson/document.h:319:82: error: cannot assign to non-static data member 'length' with const-qualified type 'const SizeType' (aka 'const unsigned int')
```
we can shorten that a bit
