From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 11:12:20 +0000
Message-ID: <307880.rc1676808365@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1676808365
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/package.nix b/pkgs/by-name/cc/cctools/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +  postInstall = ''
> +    ln -s ${targetPrefix}libtool "$out/bin/${targetPrefix}ranlib"
> +    ln -s nm-classic.1 "''${!outputMan}/share/man/man1/nm.1"
> +    ln -s otool-classic.1 "''${!outputMan}/share/man/man1/otool.1"
> +    ln -s size-classic.1 "''${!outputMan}/share/man/man1/size.1"
> +
> +    # Move GNU as to its own output to prevent it from being used accidentally.

Does it actually make sense to keep GNU as a part of cctools? Specifying cctools.gas explicitly seems no better than its own package or another source.
