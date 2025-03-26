From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Wed, 26 Mar 2025 11:44:26 +0000
Message-ID: <393287.rc2013961453@nixpkgs.nixlore.dev>
In-Reply-To: <393287.r2716810794@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.r2716810794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2013961453
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/xen/default.nix b/pkgs/build-support/xen/default.nix
> @@ -254,8 +257,8 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir --parents $out $out/share $boot
>      cp -prvd dist/install/nix/store/*/* $out/
>      cp -prvd dist/install/etc $out
> +    find dist/install/boot -type f -name '*.gz' -print -exec gunzip -k '{}' ';'
>      cp -prvd dist/install/boot $boot
> -

Very nitpicky, but `runHook` calls are usually separated by newlines (and the `preInstall` call is separated by a newline above)
