From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipxe: correct licensing information
Date: Tue, 18 Mar 2025 13:04:41 +0000
Message-ID: <390934.rc2001001068@nixpkgs.nixlore.dev>
In-Reply-To: <390934.rc2000924351@nixpkgs.nixlore.dev>
References: <390934@nixpkgs.nixlore.dev> <390934.rc2000924351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390934#discussion_r2001001068
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
> @@ -144,7 +144,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      description = "Network boot firmware";
>      homepage = "https://ipxe.org/";
> -    license = lib.licenses.gpl2Only;
> +    license = with lib.licenses; [
> +      bsd2
> +      bsd3
> +      gpl2Only
> +      gpl2Plus # with UBDL exception.

It's not necessarily contradictory, but I agree it can be misunderstood.

Some files are GPL2 only WITH UBDL while others are GPL2+ but we don't have to match the upstream SPDX identifier exactly, we can distribute the GPL2+ bits as GPL2 only - that would be `GPL-2.0-only AND GPL-2.0-only WITH UBDL-exception`.
