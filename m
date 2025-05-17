From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: enable frame pointers by default.
Date: Sat, 17 May 2025 10:27:06 +0000
Message-ID: <399014.rc2094086606@nixpkgs.nixlore.dev>
In-Reply-To: <399014.patch.95a4db7f4605@nixpkgs.nixlore.dev>
References: <399014@nixpkgs.nixlore.dev> <399014.patch.95a4db7f4605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399014#discussion_r2094086606
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -767,8 +767,12 @@ stdenvNoCC.mkDerivation {
>        export hardening_unsupported_flags="${concatStringsSep " " ccHardeningUnsupportedFlags}"
>      ''
>  
> +    + optionalString (!targetPlatform.isx86_32) ''

Could the reason for this check please be explained in a comment?
