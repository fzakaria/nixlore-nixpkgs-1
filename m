From: "gigamonster256" <gigamonster256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: Update darwin sdk version
Date: Mon, 23 Dec 2024 18:15:25 +0000
Message-ID: <361319.rc1896011570@nixpkgs.nixlore.dev>
In-Reply-To: <361319.rc1867024296@nixpkgs.nixlore.dev>
References: <361319@nixpkgs.nixlore.dev> <361319.rc1867024296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361319#discussion_r1896011570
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

I tried adding it to the nativeBuildInputs hook like I saw in a lot of other packages but it didnt seem to work. Looking more at the docs and how the hook is being used, I added to hook to skia instead of ladybird and now the application starts up properly without copying the skia binary to the app bundle.

https://github.com/user-attachments/assets/8dc4c78a-a20d-4503-867a-bae68e0cddb4
