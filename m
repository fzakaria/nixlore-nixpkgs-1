From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: fix shell completions when cross compiling
Date: Fri, 01 Dec 2023 00:54:54 +0000
Message-ID: <271072.rc1411475690@nixpkgs.nixlore.dev>
In-Reply-To: <271072.rc1411443130@nixpkgs.nixlore.dev>
References: <271072@nixpkgs.nixlore.dev> <271072.rc1411443130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271072#discussion_r1411475690
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -7,10 +7,12 @@
> [...]
>  , pcre2
> -, enableManpages ? stdenv.hostPlatform.emulatorAvailable buildPackages
>  }:
>  
> -rustPlatform.buildRustPackage rec {
> +let
> +  canRunRg = stdenv.hostPlatform.emulatorAvailable buildPackages;
> +  rg = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/rg";

my reasoning is that it's not easy to be sure that `rg`'s generated manual (and shell completions, etc) will be the same for all targets. presumably upstream now generates the manual/completions instead of shipping it in the source like they used to _because_ it depends on compile-time configuration (e.g. whether or not it's built with PCRE2) -- which could differ between this derivation and the `buildPackages.ripgrep` derivation.
