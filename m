From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:11:06 +0000
Message-ID: <346043.rc1786848881@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786133337@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786133337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786848881
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/derivation-options.nix b/pkgs/by-name/ap/apple-sdk/common/derivation-options.nix
> @@ -0,0 +1,23 @@
> [...]
> +  preInstall =
> +    super.preInstall or ""
> +    + ''
> +      platformPath=$out/Platforms/MacOSX.platform
> +      sdkpath=$platformPath/Developer/SDKs
> +    '';
> +}
> +// lib.optionalAttrs config.contentAddressedByDefault {

No. It was copied from the stdenv. Content-addressing is totally broken on aarch64-darwin. I’ve never tried it on x86_64-darwin.
