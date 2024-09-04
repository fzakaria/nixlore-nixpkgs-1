From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] balatro: init at 1.0.1n, lovely-injector: init at 0.6.0
Date: Wed, 04 Sep 2024 17:43:50 +0000
Message-ID: <338610.rc1744194403@nixpkgs.nixlore.dev>
In-Reply-To: <338610.rc1740205784@nixpkgs.nixlore.dev>
References: <338610@nixpkgs.nixlore.dev> <338610.rc1740205784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338610#discussion_r1744194403
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    mkdir -p $out/bin
> +    cat > $out/bin/balatro <<EOF
> +    #!${pkgs.stdenv.shell}
> +    ${
> +      if withMods then "LD_PRELOAD=${pkgs.lovely-injector}/lib/liblovely.so" else ""
> +    } exec $out/share/Balatro
> +    EOF
> +    chmod +x $out/bin/balatro

In that case please also add comments in the code explaining this
