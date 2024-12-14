From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamb: cleaning
Date: Sat, 14 Dec 2024 22:54:51 +0000
Message-ID: <365160.rc1885415671@nixpkgs.nixlore.dev>
In-Reply-To: <365160.rc1885414412@nixpkgs.nixlore.dev>
References: <365160@nixpkgs.nixlore.dev> <365160.rc1885414412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365160#discussion_r1885415671
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/iamb/package.nix b/pkgs/by-name/ia/iamb/package.nix
> @@ -14,29 +15,53 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    darwin.apple_sdk.frameworks.AppKit
> -    darwin.apple_sdk.frameworks.Cocoa
> +
> +  preBuild = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  # preCheck = ''

Yep, that's a mistake. Removed.
