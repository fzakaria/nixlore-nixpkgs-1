From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: drop `darwinMinVersionHook` for macOS < 11
Date: Sat, 04 Jan 2025 08:35:00 +0000
Message-ID: <370693.rc1902835405@nixpkgs.nixlore.dev>
In-Reply-To: <370693.rc1902240393@nixpkgs.nixlore.dev>
References: <370693@nixpkgs.nixlore.dev> <370693.rc1902240393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370693#discussion_r1902835405
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
> @@ -40,16 +38,10 @@ rustPlatform.buildRustPackage rec {
> [...]
>    ];
>  
> -  buildInputs =
> -    [
> -      fontconfig
> -      (lib.getDev openssl)
> -    ]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [

Indeed, it builds fine from this branch.
