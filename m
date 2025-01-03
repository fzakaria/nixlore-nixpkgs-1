From: "kmatasfp" <kmatasfp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: drop `darwinMinVersionHook` for macOS < 11
Date: Fri, 03 Jan 2025 23:48:14 +0000
Message-ID: <370693.rc1902240393@nixpkgs.nixlore.dev>
In-Reply-To: <370693.patch.6945ed91ddb8@nixpkgs.nixlore.dev>
References: <370693@nixpkgs.nixlore.dev> <370693.patch.6945ed91ddb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370693#discussion_r1902240393
X-GitHub-Login: kmatasfp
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

I think this is/was needed because of build issues on x86_64-darwin. cc @GaetanLepage for more details. Was added in this PR https://github.com/NixOS/nixpkgs/pull/362634
