From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grandperspective: 3.4.2 -> 3.5.1, add update script
Date: Sat, 28 Dec 2024 15:40:13 +0000
Message-ID: <368605.rc1898943506@nixpkgs.nixlore.dev>
In-Reply-To: <368605.patch.0cb7e95fcf07@nixpkgs.nixlore.dev>
References: <368605@nixpkgs.nixlore.dev> <368605.patch.0cb7e95fcf07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368605#discussion_r1898943506
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grandperspective/package.nix b/pkgs/by-name/gr/grandperspective/package.nix
> @@ -29,6 +34,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    text = ''
> +      url="https://sourceforge.net/p/grandperspectiv/documentation/ci/master/tree/CHANGES.txt?format=raw"
> +      version=$(curl -s "$url" | grep -oP 'Version \K[0-9.]+(?=,)' | head -n 1)
> +      update-source-version grandperspective "$version"
> +    '';
> +  });
> +
>    meta = with lib; {

```suggestion
  meta = {
```
Nit. We try to avoid using the `with;` pattern.
