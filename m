From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: rework, clean up, and document the cursed symlink hack
Date: Sun, 02 Feb 2025 15:53:52 +0000
Message-ID: <378569.rc1938522630@nixpkgs.nixlore.dev>
In-Reply-To: <378569.patch.97a3367a330c@nixpkgs.nixlore.dev>
References: <378569@nixpkgs.nixlore.dev> <378569.patch.97a3367a330c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378569#discussion_r1938522630
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
> @@ -210,112 +209,136 @@ originalAttrs:
> [...]
> -        mkdir -p "$out/''${targetConfig}/lib"
> -        mkdir -p "''${!outputLib}/''${targetConfig}/lib"
> +        declare -ga compatibilitySymlinks=()
> +
> +        makeCompatibilitySymlink() {
> +          for output in "$out" "''${!outputLib}"; do
> +            local srcPath="$1"
> +            local dstPath="$output/$2"

Imho the terms of `src` and `dst` are somewhat ill-suited here, as I'm reading it as "make (a) compatibility symlink (from) `src` to `dst`", but the link is pointing in the other direction. The manpage of `ln` uses TARGET and LINK_NAME instead, and I find that to be a lot less confusing. How about using these terms here as well?
