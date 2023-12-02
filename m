From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: fix shell completions when cross compiling
Date: Sat, 02 Dec 2023 16:02:52 +0000
Message-ID: <271072.rc1412832246@nixpkgs.nixlore.dev>
In-Reply-To: <271072.rc1411443130@nixpkgs.nixlore.dev>
References: <271072@nixpkgs.nixlore.dev> <271072.rc1411443130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271072#discussion_r1412832246
X-GitHub-Login: SuperSandro2000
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

fine for me
