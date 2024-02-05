From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: compile with harfbuzz
Date: Mon, 05 Feb 2024 17:41:32 +0000
Message-ID: <283527.rc1478636036@nixpkgs.nixlore.dev>
In-Reply-To: <283527.patch.bb6e8320e5fa@nixpkgs.nixlore.dev>
References: <283527@nixpkgs.nixlore.dev> <283527.patch.bb6e8320e5fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283527#discussion_r1478636036
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -482,6 +484,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (enableFeature withGme "libgme")
>      (enableFeature withGnutls "gnutls")
>      (enableFeature withGsm "libgsm")
> +    (optionalString (lib.versionAtLeast finalAttrs.version "6.1") (enableFeature withHarfbuzz "libharfbuzz"))

Please use this pattern @jopejoe1 suggested; in line with the rest of the optional enable flags. They recently cleaned this up.
