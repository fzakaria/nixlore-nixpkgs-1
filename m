From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anyrun: mark darwin unsupported
Date: Wed, 13 Nov 2024 01:51:42 +0000
Message-ID: <355557.rc1839211732@nixpkgs.nixlore.dev>
In-Reply-To: <355557.patch.e52b835f2535@nixpkgs.nixlore.dev>
References: <355557@nixpkgs.nixlore.dev> <355557.patch.e52b835f2535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355557#discussion_r1839211732
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
> @@ -73,5 +71,6 @@ rustPlatform.buildRustPackage rec {
>        NotAShelf
>      ];
>      mainProgram = "anyrun";
> +    supportedSystems = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
```
or leave platforms alone and set 

```nix
badPlatforms = lib.platforms.darwin;
```
