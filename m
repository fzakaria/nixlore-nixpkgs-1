From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 21:41:07 +0000
Message-ID: <307880.rc1676953588@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1676808365@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1676808365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1676953588
X-GitHub-Login: reckenrode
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

It all comes from the same upstream source. Building it separately would require duplicating parts of the cctools `meson.build`, which doesn’t seem worth the effort (especially when the only in-tree user is GNAT).
