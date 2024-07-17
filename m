From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flaresolverr: init at 3.3.21 + nixos/flaresolverr: initial commit
Date: Wed, 17 Jul 2024 07:32:12 +0000
Message-ID: <324894.rc1680566674@nixpkgs.nixlore.dev>
In-Reply-To: <324894.patch.ebbc04096888@nixpkgs.nixlore.dev>
References: <324894@nixpkgs.nixlore.dev> <324894.patch.ebbc04096888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324894#discussion_r1680566674
X-GitHub-Login: K900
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

Can this be `xorg.xvfb`?
