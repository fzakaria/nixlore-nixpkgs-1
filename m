From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] where-is-my-sddm-theme: 1.9.1 -> 1.9.2
Date: Wed, 12 Jun 2024 13:18:22 +0000
Message-ID: <319311.rc1636450258@nixpkgs.nixlore.dev>
In-Reply-To: <319311.rc1636446276@nixpkgs.nixlore.dev>
References: <319311@nixpkgs.nixlore.dev> <319311.rc1636446276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319311#discussion_r1636450258
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix b/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix
> @@ -33,13 +33,13 @@ lib.checkListOfEnum "where-is-my-sddm-theme: variant" validVariants variants
> [...]
> +  version = "1.9.2";
>  
>    src = fetchFromGitHub {
>      owner = "stepanzubkov";
> -    repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-o9SpzSmHygHix3BUaMQRwLvgy2BdDsBXmiLDU+9u/6Q=";
> +    repo = "where-is-my-sddm-theme";

The style convention is to use `nixfmt-rfc-style` now (see RFC 0166), but I personally enforce it only on new files to avoid dealing with a huge diff.

Re-using `pname` is a bad idea, it creates a binding that goes too far. In case of `pname` attribute change, the derivation is broken. This is not a good practice to reuse it.

Using `with lib;` at the beginning of a set is also a bad practice, et we maintainers are trying to get rid of them when we see it.

What did Gaetan is fine, I don't think we should spend more time discussing these details.
