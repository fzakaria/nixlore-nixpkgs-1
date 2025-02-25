From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Tue, 25 Feb 2025 15:56:54 +0000
Message-ID: <384838.rc1970073390@nixpkgs.nixlore.dev>
In-Reply-To: <384838.patch.1161ba59a7be@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev> <384838.patch.1161ba59a7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#discussion_r1970073390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -56,28 +75,85 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    git
> +    python3
> +  ];
>  
>    preInstall = ''
>      find ./target -name libswc_common${stdenv.hostPlatform.extensions.sharedLibrary} -delete
> +    find ./target -name libtest_ffi${stdenv.hostPlatform.extensions.sharedLibrary} -delete
> +    find ./target -name libtest_napi${stdenv.hostPlatform.extensions.sharedLibrary} -delete

We can probably combine those into one to not traverse everything 3 times.
