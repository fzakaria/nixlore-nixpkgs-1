From: "gigamonster256" <gigamonster256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: Update darwin sdk version
Date: Tue, 03 Dec 2024 04:26:55 +0000
Message-ID: <361319.rc1867024296@nixpkgs.nixlore.dev>
In-Reply-To: <361319.patch.9dfb922a3577@nixpkgs.nixlore.dev>
References: <361319@nixpkgs.nixlore.dev> <361319.patch.9dfb922a3577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361319#discussion_r1867024296
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -139,6 +135,8 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
>      mkdir -p $out/Applications $out/bin
>      mv $out/bundle/Ladybird.app $out/Applications
> +    # copy skia to the bundle - there's gotta be a better way to do this...

I tried using fixDarwinDylibNames to get the rpath for libskia.dylib working but couldn't figure it out.
