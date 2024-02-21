From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arcticons-sans: init at 0.580
Date: Wed, 21 Feb 2024 21:38:17 +0000
Message-ID: <278709.rc1498345540@nixpkgs.nixlore.dev>
In-Reply-To: <278709.r1894467137@nixpkgs.nixlore.dev>
References: <278709@nixpkgs.nixlore.dev> <278709.r1894467137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278709#discussion_r1498345540
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/arcticons-sans/default.nix b/pkgs/data/fonts/arcticons-sans/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchzip {
> +    hash = "sha256-BRyYHOuz7zxD1zD4L4DmI9dFhGePmGFDqYmS0DIbvi8=";
> +    url = "https://github.com/arcticons-team/arcticons-font/archive/refs/tags/${finalAttrs.version}.zip";
> +  };
> +
> +  version = "0.580";
> +})

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "arcticons-sans";
  version = "0.580";

  src = fetchzip {
    hash = "sha256-BRyYHOuz7zxD1zD4L4DmI9dFhGePmGFDqYmS0DIbvi8=";
    url = "https://github.com/arcticons-team/arcticons-font/archive/refs/tags/${finalAttrs.version}.zip";
  };

  installPhase = ''
    runHook preInstall

    install -D -m444 -t $out/share/fonts/opentype $src/*.otf

    runHook postInstall
  '';

  meta = {
    description = "Arcticons Sans";
    homepage = "https://github.com/arcticons-team/arcticons-font";
    license = lib.licenses.ofl;
    maintainers = with lib.maintainers; [ asininemonkey ];
  };
})
```
Please sort the attributes in the correct order.
The long description is intended to be loonnnggg so multiple sentences, so I think we can just drop it here. 
Setting platforms to all is unneeded since the implicit platforms attribute set by stdenvNoCC should be fine.
