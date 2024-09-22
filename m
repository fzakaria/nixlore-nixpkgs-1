From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mistral-rs: fix cuda support
Date: Sun, 22 Sep 2024 09:02:41 +0000
Message-ID: <343254.rc1770272443@nixpkgs.nixlore.dev>
In-Reply-To: <343254.patch.0c507df09065@nixpkgs.nixlore.dev>
References: <343254@nixpkgs.nixlore.dev> <343254.patch.0c507df09065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343254#discussion_r1770272443
X-GitHub-Login: Aleksanaa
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

Can we use `autoPatchelfHook` with `runtimeDependencies` (Since there are only this two executables)?

https://nixos.org/manual/nixpkgs/unstable/#setup-hook-autopatchelfhook
