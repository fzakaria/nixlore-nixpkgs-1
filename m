From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edirect: init at 23.6.20250307
Date: Mon, 17 Mar 2025 18:31:02 +0000
Message-ID: <390723.rc1999391938@nixpkgs.nixlore.dev>
In-Reply-To: <390723.patch.66ee88f1d31d@nixpkgs.nixlore.dev>
References: <390723@nixpkgs.nixlore.dev> <390723.patch.66ee88f1d31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390723#discussion_r1999391938
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edirect/package.nix b/pkgs/by-name/ed/edirect/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +  installPhase = ''
> +        mkdir -p $out/bin $out/edirect
> +        cp -r * $out/edirect/
> +        for tool in xtract rchive transmute; do
> +          cat > $out/bin/$tool <<EOF
> +    #!/bin/sh
> +    exec $out/edirect/$tool.$mainPlatform "\$@"
> +    EOF

This seems like unnecessary wrapping? Why not have all binary using the same name in `$out/bin` directly (so without the `$mainPlaform` extension?
