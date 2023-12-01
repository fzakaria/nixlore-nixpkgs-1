From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: fix shell completions when cross compiling
Date: Fri, 01 Dec 2023 00:10:27 +0000
Message-ID: <271072.rc1411443130@nixpkgs.nixlore.dev>
In-Reply-To: <271072.patch.71b9377fab4f@nixpkgs.nixlore.dev>
References: <271072@nixpkgs.nixlore.dev> <271072.patch.71b9377fab4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271072#discussion_r1411443130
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

Why do we always need to use an emulator? Shouldn't we avoid those and rather use buildPackages.rg?
