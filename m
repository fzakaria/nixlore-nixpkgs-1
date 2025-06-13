From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.gpm: fix build
Date: Fri, 13 Jun 2025 14:29:32 +0000
Message-ID: <415440.rc2145224047@nixpkgs.nixlore.dev>
In-Reply-To: <415440.patch.50d43d29091b@nixpkgs.nixlore.dev>
References: <415440@nixpkgs.nixlore.dev> <415440.patch.50d43d29091b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415440#discussion_r2145224047
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gpm/default.nix b/pkgs/servers/gpm/default.nix
> @@ -70,7 +70,11 @@ stdenv.mkDerivation {
> [...]
>    # Provide libgpm.so for compatibility
>    postInstall = ''
> -    ln -sv $out/lib/libgpm.so.2 $out/lib/libgpm.so
> +    if test -e "$out/lib/libgpm.so.2"; then
> +      ln -sv "$out/lib/libgpm.so.2" "$out/lib/libgpm.so"
> +    else
> +      rm -f "$out/lib/libgpm.so.2"
> +    fi

Sorry, I don't quite understand this. `-e` only checks whether it exists, so we remove it when it doesn't exist?
