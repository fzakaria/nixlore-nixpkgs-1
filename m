From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamb: cleaning
Date: Sat, 14 Dec 2024 22:49:13 +0000
Message-ID: <365160.rc1885414412@nixpkgs.nixlore.dev>
In-Reply-To: <365160.patch.cf7a5af378f5@nixpkgs.nixlore.dev>
References: <365160@nixpkgs.nixlore.dev> <365160.patch.cf7a5af378f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365160#discussion_r1885414412
X-GitHub-Login: drupol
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

Do we need to keep this?
