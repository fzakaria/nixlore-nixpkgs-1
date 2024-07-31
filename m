From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Wed, 31 Jul 2024 22:04:09 +0000
Message-ID: <318614.rc1699154242@nixpkgs.nixlore.dev>
In-Reply-To: <318614.rc1698045026@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.rc1698045026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1699154242
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -334,36 +334,44 @@ appendToVar() {
> [...]
> +        fi
> +    done
> +}
>  
> +# Separates a list of things by $1 separator.
> +# For arrays each item is separated, for strings whitespace is replaced.
> +# To be used for partial support of structuredAttrs.
> +separateBy() {

`concatStringsSep` would be familiar from nix, `join` might be familiar to python users
