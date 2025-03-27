From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 09:22:04 +0000
Message-ID: <393287.rc2016042827@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2013963944@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2013963944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2016042827
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/xen/default.nix b/pkgs/build-support/xen/default.nix
> @@ -254,8 +257,8 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir --parents $out $out/share $boot
>      cp -prvd dist/install/nix/store/*/* $out/
>      cp -prvd dist/install/etc $out
> +    find dist/install/boot -type f -name '*.gz' -print -exec gunzip -k '{}' ';'

That's fair, I originally had a comment here for the same reason, but removed it because I wasn't sure if it was common to put comments in scripts within Nix. Thanks for the suggestion, I've added it to the commit I've pushed.
