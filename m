From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: installShellFiles when cross compiling
Date: Sat, 05 Jul 2025 10:19:27 +0000
Message-ID: <422602.rc2187060279@nixpkgs.nixlore.dev>
In-Reply-To: <422602.rc2187014334@nixpkgs.nixlore.dev>
References: <422602@nixpkgs.nixlore.dev> <422602.rc2187014334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422602#discussion_r2187060279
X-GitHub-Login: phanirithvij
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

you're right, I assumed there was a reason for adding it. I had `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` enabled on my system which unfortunately also works in the nix sandbox (which I assumed it won't) so the cross compilation worked.
