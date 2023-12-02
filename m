From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: fix shell completions when cross compiling
Date: Sat, 02 Dec 2023 13:08:55 +0000
Message-ID: <271072.rc1412797660@nixpkgs.nixlore.dev>
In-Reply-To: <271072.rc1411443130@nixpkgs.nixlore.dev>
References: <271072@nixpkgs.nixlore.dev> <271072.rc1411443130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271072#discussion_r1412797660
X-GitHub-Login: Ma27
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

> Shouldn't we avoid those

Aren't emulators for precisely that case, the program itself is required for some assets (such as documentation), but you can't invoke it directly because you're doing a cross-build?

Is there any previous discussion btw? Otherwise I'm inclined to merge and an issue should be opened instead where the use of buildPackages.X vs emulators should be discussed so that we have a consistent decision and don't need to negotiate that on every PR that makes use of that.
