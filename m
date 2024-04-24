From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs-tools: 1.4.1 -> 1.7.0
Date: Wed, 24 Apr 2024 09:14:28 +0000
Message-ID: <304761.rc1577565590@nixpkgs.nixlore.dev>
In-Reply-To: <304761.rc1576635900@nixpkgs.nixlore.dev>
References: <304761@nixpkgs.nixlore.dev> <304761.rc1576635900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304761#discussion_r1577565590
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -65,20 +57,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    src = finalAttrs.src;
> +    hash = "sha256-RsRz/nb8L+pL1U4l6RnvqeDFddPvcBFH4wdV7G60pxA=";
> +  };
>  
>    makeFlags = [
> -    "PREFIX=${placeholder "out"}"
> +    "DESTDIR=${placeholder "out"}"
> +    "PREFIX="

No, because this package doesn't use autotools, and localstatedir would only cover that one directory, not the whole thing.

The right thing to do is generally set PREFIX, and not set DESTDIR, like it was before.  Why did you change it?
