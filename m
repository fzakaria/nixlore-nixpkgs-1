From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 05:08:39 +0000
Message-ID: <307880.rc1667256937@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.f02b50ba18e5@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.f02b50ba18e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667256937
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +    ln -s '${targetPrefix}unwinddump' "$out/bin/${targetPrefix}dwarfdump"
> +    ln -s unwinddump.1 "$out/share/man/man1/dwarfdump.1"
> +    ln -s ld-classic.1 "$out/share/man/man1/ld.1"
> +    ln -s ld.1 "$out/share/man/man1/ld64.1"
> +    moveToOutput lib/libprunetrie.a "$dev"
> +  '';
> +
> +  __structuredAttrs = true;

is this required? i thought it is needed for things like having spaces in `buildFlags = [ "CFLAGS=-ggdb -Od"  ];`
