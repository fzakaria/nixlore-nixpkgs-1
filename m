From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipxe: correct licensing information
Date: Sat, 22 Mar 2025 09:12:42 +0000
Message-ID: <390934.rc2008722507@nixpkgs.nixlore.dev>
In-Reply-To: <390934.patch.2b4700159d21@nixpkgs.nixlore.dev>
References: <390934@nixpkgs.nixlore.dev> <390934.patch.2b4700159d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390934#discussion_r2008722507
X-GitHub-Login: jopejoe1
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

The UBDL exception should be added to lib.license and then be used here, similar as to how llvm-exception is also treated as a regular license in nixpkgs (mainly because we currently don't have a better way)
