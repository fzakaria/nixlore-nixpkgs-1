From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: 7.8.3 -> 7.9.0
Date: Tue, 18 Feb 2025 10:36:12 +0000
Message-ID: <378686.rc1959480704@nixpkgs.nixlore.dev>
In-Reply-To: <378686.patch.0884072072a2@nixpkgs.nixlore.dev>
References: <378686@nixpkgs.nixlore.dev> <378686.patch.0884072072a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378686#discussion_r1959480704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
> @@ -46,25 +47,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    substituteInPlace extra/tauonmb.desktop --replace-fail 'Exec=/opt/tauon-music-box/tauonmb.sh' 'Exec=${placeholder "out"}/bin/tauon'
> -  '';
> -
> -  postBuild = ''
> -    bash ./compile-phazor.sh
> -    bash ./compile-phazor-pipewire.sh
> +    substituteInPlace src/tauon/t_modules/t_phazor.py \
> +      --replace-fail 'base_path = Path(pctl.install_directory).parent.parent / "build"' 'base_path = Path("${placeholder "out"}/lib/python3.12/site-packages")'

```suggestion
      --replace-fail 'base_path = Path(pctl.install_directory).parent.parent / "build"' 'base_path = Path("${placeholder "out"}/${python3.sitePackages}")'
```
