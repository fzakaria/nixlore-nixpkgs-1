From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Mon, 03 Mar 2025 23:01:54 +0000
Message-ID: <386013.rc1978361289@nixpkgs.nixlore.dev>
In-Reply-To: <386013.patch.dd87a30c58b9@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.patch.dd87a30c58b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1978361289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib
> +    cp -r . $out/lib/glitchtip
> +    chmod +x $out/lib/glitchtip/manage.py
> +    makeWrapper $out/lib/glitchtip/manage.py $out/bin/glitchtip \
> +      --prefix PYTHONPATH : "$PYTHONPATH"

I think we can get away by using buildInputs with the python dependencies here. That would be cool as propagating is always pushing things up which is not that great.
