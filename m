From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/repart-image: refactor to use mkDerivation instead of runCommand
Date: Wed, 20 Mar 2024 17:11:43 +0000
Message-ID: <297224.rc1532491678@nixpkgs.nixlore.dev>
In-Reply-To: <297224.rc1530823811@nixpkgs.nixlore.dev>
References: <297224@nixpkgs.nixlore.dev> <297224.rc1530823811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297224#discussion_r1532491678
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
> @@ -79,10 +74,11 @@ let
> [...]
>  in
>  
> -runCommand imageFileBasename
> -{
> +stdenvNoCC.mkDerivation (finalAttrs: {
>    __structuredAttrs = true;
>  
> +  name = imageFileBasename;

Ok, good point! The version is now set together with `pname` if `version` is not null, otherwise only `name` is set.
