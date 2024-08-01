From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Thu, 01 Aug 2024 16:58:10 +0000
Message-ID: <318614.rc1700518223@nixpkgs.nixlore.dev>
In-Reply-To: <318614.rc1698045026@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.rc1698045026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1700518223
X-GitHub-Login: wolfgangwalther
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

> I'm still concerned about the behaviour with the structured attrs on

Not sure what you mean by that. Was this about the associative array stuff or something else?
