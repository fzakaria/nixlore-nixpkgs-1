From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: installShellFiles when cross compiling
Date: Sat, 05 Jul 2025 09:27:33 +0000
Message-ID: <422602.rc2187014334@nixpkgs.nixlore.dev>
In-Reply-To: <422602.patch.d4109acb630b@nixpkgs.nixlore.dev>
References: <422602@nixpkgs.nixlore.dev> <422602.patch.d4109acb630b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422602#discussion_r2187014334
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
> @@ -50,17 +47,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--skip=utils::url::test::unsafe_ignore_cert"
>    ];
>  
> -  postInstall =
> -    ''
> -      rm "$out/bin/test-process-plugin"
> -    ''
> -    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

My understanding is that this idiom helps prevent issues with cross-compilation.

https://github.com/NixOS/nixpkgs/blob/8d6345916ebe3c0e93b6dafa6fec7b21aa43a827/doc/hooks/installShellFiles.section.md?plain=1#L87-L110
