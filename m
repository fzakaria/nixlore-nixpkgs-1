From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flaresolverr: init at 3.3.21 + nixos/flaresolverr: initial commit
Date: Fri, 19 Jul 2024 17:57:18 +0000
Message-ID: <324894.rc1684728202@nixpkgs.nixlore.dev>
In-Reply-To: <324894.rc1680566674@nixpkgs.nixlore.dev>
References: <324894@nixpkgs.nixlore.dev> <324894.rc1680566674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324894#discussion_r1684728202
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flaresolverr/package.nix b/pkgs/by-name/fl/flaresolverr/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share/${finalAttrs.pname}-${finalAttrs.version}}
> +    cp -r * $out/share/${finalAttrs.pname}-${finalAttrs.version}/.
> +
> +    makeWrapper ${python}/bin/python $out/bin/flaresolverr \
> +      --add-flags "$out/share/${finalAttrs.pname}-${finalAttrs.version}/src/flaresolverr.py" \
> +      --prefix PATH : "${lib.makeBinPath [ xorg.xorgserver ]}"

Apparently, it can. The `xvfb` attribute didn't exist at the time of the commit, though.
