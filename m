From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] froide: init at 0-unstable-2024-11-22
Date: Thu, 14 Nov 2024 15:43:50 +0000
Message-ID: <355835.rc1842448797@nixpkgs.nixlore.dev>
In-Reply-To: <355835.patch.b59765289c39@nixpkgs.nixlore.dev>
References: <355835@nixpkgs.nixlore.dev> <355835.patch.b59765289c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355835#discussion_r1842448797
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/froide/package.nix b/pkgs/by-name/fr/froide/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +  postBuild = ''
> +    pnpm run build
> +  '';
> +
> +  postInstall = ''
> +    cp manage.py $out/
> +    makeWrapper $out/manage.py $out/bin/froide \
> +      --prefix PYTHONPATH : "$PYTHONPATH" \

This should already happen when patching interpreters in fixupPhase
