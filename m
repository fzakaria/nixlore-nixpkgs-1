From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: set XDG_DATA_DIRS so imhex is able to find pattern files
Date: Mon, 18 Nov 2024 13:13:19 +0000
Message-ID: <354906.rc1846562277@nixpkgs.nixlore.dev>
In-Reply-To: <354906.patch.8b5459468498@nixpkgs.nixlore.dev>
References: <354906@nixpkgs.nixlore.dev> <354906.patch.8b5459468498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354906#discussion_r1846562277
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
> @@ -82,6 +82,7 @@ stdenv'.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs =
>      [
> +      makeWrapper

Note that this makes the `lib.optionals stdenv.isDarwin [ makeWrapper ]` line below redundant.(=> See https://github.com/NixOS/nixpkgs/pull/355911)
