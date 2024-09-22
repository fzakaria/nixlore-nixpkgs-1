From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mistral-rs: fix cuda support
Date: Sun, 22 Sep 2024 22:03:27 +0000
Message-ID: <343254.rc1770644651@nixpkgs.nixlore.dev>
In-Reply-To: <343254.rc1770272443@nixpkgs.nixlore.dev>
References: <343254@nixpkgs.nixlore.dev> <343254.rc1770272443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343254#discussion_r1770644651
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
> @@ -178,6 +184,28 @@ rustPlatform.buildRustPackage rec {
>      "--skip=util::tests::test_parse_image_url"
>    ];
>  
> +  postFixup = lib.optionalString cudaSupport (
> +    let
> +      patchelfCommand = binaryName: ''
> +        patchelf \
> +          --add-rpath ${

![image](https://github.com/user-attachments/assets/88d2aaeb-b6f2-4eee-9221-2e4c30eb7e5b)

This is the result of `patchelf --print-rpath` for the two variants.
