From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Thu, 20 Mar 2025 20:10:16 +0000
Message-ID: <384323.rc2006371936@nixpkgs.nixlore.dev>
In-Reply-To: <384323.patch.3e77df99289a@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev> <384323.patch.3e77df99289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#discussion_r2006371936
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
> @@ -142,13 +144,13 @@ rustPlatform.buildRustPackage {
> [...]
> +      Additionally, overriding the `withRuffleTools` input to
> +      `true` will build all the available packages in the ruffle
> +      project, including the `exporter` and `scanner` utilities.
>      '';
>      homepage = "https://ruffle.rs/";
>      downloadPage = "https://ruffle.rs/downloads";
> -    changelog = "https://github.com/ruffle-rs/ruffle/releases/tag/${version}";
> +    changelog = "https://github.com/ruffle-rs/ruffle/releases/tag/${finalAttrs.version}";

Sorry to drag this out even further, but this also needs to be something like `${lib.strings.removePrefix "0-" finalAttrs.version}` for obvious reasons. (I am not really 100% sure why we have to deal with this numeric prefix thing, but it sure feels like it creates quite a mess to clean up later. I hope it is particularly useful for Nixpkgs.)
