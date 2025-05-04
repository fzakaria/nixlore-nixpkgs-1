From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: restore darwin support
Date: Sun, 04 May 2025 17:42:23 +0000
Message-ID: <403993.rc2072670912@nixpkgs.nixlore.dev>
In-Reply-To: <403993.rc2072565968@nixpkgs.nixlore.dev>
References: <403993@nixpkgs.nixlore.dev> <403993.rc2072565968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403993#discussion_r2072670912
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -34,13 +64,22 @@ let
> [...]
> +        ''
> +      else
> +        ''
> +          runHook preInstall
> +          mkdir -p $out/Applications
> +          cp -R *.app $out/Applications/
> +          runHook postInstall
> +        '';

I am not sure. On Mac, one doesn't, in general, carry `/bin/*` files in UI bundle packages.
