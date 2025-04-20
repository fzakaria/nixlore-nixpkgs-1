From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3-image: add option to disable stb and modernize
Date: Sun, 20 Apr 2025 14:43:26 +0000
Message-ID: <400078.rc2051739384@nixpkgs.nixlore.dev>
In-Reply-To: <400078.patch.c705d86bbc57@nixpkgs.nixlore.dev>
References: <400078@nixpkgs.nixlore.dev> <400078.patch.c705d86bbc57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400078#discussion_r2051739384
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
> @@ -39,18 +42,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  buildInputs =
> +    [
> +      sdl3
> +      libtiff
> +      libwebp
> +      libavif
> +    ]
> +    ++ (lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.Foundation)

You shouldn't need Foundation anymore btw, see also https://github.com/NixOS/nixpkgs/pull/398707
