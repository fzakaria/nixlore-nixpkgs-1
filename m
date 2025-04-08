From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/image/amazon: introduce
Date: Tue, 08 Apr 2025 07:55:55 +0000
Message-ID: <346940.rc2032618294@nixpkgs.nixlore.dev>
In-Reply-To: <346940.patch.6c9a6b20b493@nixpkgs.nixlore.dev>
References: <346940@nixpkgs.nixlore.dev> <346940.patch.6c9a6b20b493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346940#discussion_r2032618294
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/images.nix b/nixos/modules/image/images.nix
> @@ -9,7 +9,7 @@ let
>    inherit (lib) types;
>  
>    imageModules = {
> -    amazon = ../../maintainers/scripts/ec2/amazon-image.nix;
> +    amazon = ./amazon.nix;

For this to work properly with `nixos-rebuild build-image`, we need to use or set the options in ./file-options.nix; at the very least `image.baseName`.

Those are quite similar to `image.repart.imageFileBasename` and friends, and could maybe be unified. The reason for me introducing file-options.nix and friends was that i needed them to be writable for some images as well as having the option of setting just the extension iirc.
