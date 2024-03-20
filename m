From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/repart-image: refactor to use mkDerivation instead of runCommand
Date: Wed, 20 Mar 2024 17:46:06 +0000
Message-ID: <297224.rc1532540210@nixpkgs.nixlore.dev>
In-Reply-To: <297224.patch.d7ef2defdadd@nixpkgs.nixlore.dev>
References: <297224@nixpkgs.nixlore.dev> <297224.patch.d7ef2defdadd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297224#discussion_r1532540210
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
> @@ -78,9 +75,11 @@ let
> [...]
> +  stdenvNoCC.mkDerivation (finalAttrs:
> +  (if (version != null)
> +  then { pname = name; inherit version; }
> +  else { inherit name;  }
> +  ) // {
>    __structuredAttrs = true;
>  
>    nativeBuildInputs = [

I just noticed that `compressionPkg` should also only be included here if `compression.enable == true`
