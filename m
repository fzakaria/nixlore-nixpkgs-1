From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] treewide: fix packages that use cmake strict deps when cmake strict deps works
Date: Sat, 27 Jul 2024 19:17:49 +0000
Message-ID: <324545.rc1694006240@nixpkgs.nixlore.dev>
In-Reply-To: <324545.patch.4337744556b5@nixpkgs.nixlore.dev>
References: <324545@nixpkgs.nixlore.dev> <324545.patch.4337744556b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324545#discussion_r1694006240
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
> @@ -40,10 +40,10 @@ stdenv.mkDerivation rec {
> [...]
>  
>    nativeBuildInputs
> -     = [ cmake ]
> +     = [ cmake python3 ]
>      ++ (lib.optional enableGui wrapQtAppsHook);
>    buildInputs
> -     = [ boostPython python3 eigen python3Packages.apycula ]
> +     = [ boostPython eigen python3Packages.apycula ]

Yea I think these should use `python3Packages` and `python3Packages.python` but I'll submit this separately
