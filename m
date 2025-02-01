From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: fix missing path substitution
Date: Sat, 01 Feb 2025 18:58:51 +0000
Message-ID: <378589.rc1938326730@nixpkgs.nixlore.dev>
In-Reply-To: <378589.patch.43abbf7606a1@nixpkgs.nixlore.dev>
References: <378589@nixpkgs.nixlore.dev> <378589.patch.43abbf7606a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378589#discussion_r1938326730
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
> @@ -79,6 +79,9 @@ python.pkgs.buildPythonApplication rec {
>      substituteInPlace frigate/detectors/detector_config.py \
>        --replace-fail "/labelmap.txt" "${placeholder "out"}/share/frigate/labelmap.txt"
>  
> +    substituteInPlace frigate/api/media.py \
> +      --replace-fail "/opt/frigate/" "${placeholder "out"}/${python.sitePackages}/"
> +
>      substituteInPlace frigate/output/birdseye.py \
>        --replace-fail "/opt/frigate/" "${placeholder "out"}/${python.sitePackages}/"

```suggestion
    substituteInPlace frigate/output/birdseye.py frigate/api/media.py \
      --replace-fail "/opt/frigate/" "${placeholder "out"}/${python.sitePackages}/"
```
