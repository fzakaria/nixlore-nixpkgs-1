From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brogue: fix build, update upstream url
Date: Tue, 06 May 2025 19:24:11 +0000
Message-ID: <403407.rc2076113706@nixpkgs.nixlore.dev>
In-Reply-To: <403407.patch.c846a4c531b4@nixpkgs.nixlore.dev>
References: <403407@nixpkgs.nixlore.dev> <403407.patch.c846a4c531b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403407#discussion_r2076113706
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brogue/package.nix b/pkgs/by-name/br/brogue/package.nix
> @@ -14,9 +14,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +    tar -xf $src
> +    sourceRoot=$(echo brogue-*)
> +    chmod -R u+w $sourceRoot
> +
> +    runHook postUnpack
> +  '';
> +

You can use [`unpackCmd`](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-unpackCmd). Better yet, if you add the extension to the fetcher by adding `name = "brogue.tar.gz"` to `fetchurl` (or `extension = "tar.gz"` to fetchzip) automatic unpacking will work without having to specify the command
