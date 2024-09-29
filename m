From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: use SeaBIOS' `passthru.firmware` attribute
Date: Sun, 29 Sep 2024 22:53:48 +0000
Message-ID: <345324.rc1780196581@nixpkgs.nixlore.dev>
In-Reply-To: <345324.rc1780194929@nixpkgs.nixlore.dev>
References: <345324@nixpkgs.nixlore.dev> <345324.rc1780194929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345324#discussion_r1780196581
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seabios/package.nix b/pkgs/by-name/se/seabios/package.nix
> @@ -29,20 +33,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    });
> -  in ''
> -    cp ${config} .config
> -    make olddefconfig
> -  '';
> +  postConfigure =
> +    let
> +      config = writeText "config.txt" (

That's just formatting. Anderson used a generator to write the necessary build configuration.
