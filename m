From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib-bin: cudatoolkit -> redist packages
Date: Mon, 19 Feb 2024 01:48:56 +0000
Message-ID: <288829.rc1493918740@nixpkgs.nixlore.dev>
In-Reply-To: <288829@nixpkgs.nixlore.dev>
References: <288829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288829#discussion_r1493918740
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5800,7 +5800,9 @@ self: super: with self; {
>  
>    javaproperties = callPackage ../development/python-modules/javaproperties { };
>  
> -  jax = callPackage ../development/python-modules/jax { };
> +  jax = callPackage ../development/python-modules/jax {
> +    inherit (pkgs.writers) writePython3Bin;

I think it's OK to just take `writers` as argument (there prboably are precedents of doing so. Tbd: check)
