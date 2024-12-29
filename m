From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperrogue: 13.0v -> 13.0w
Date: Sun, 29 Dec 2024 08:10:15 +0000
Message-ID: <367624.rc1899083109@nixpkgs.nixlore.dev>
In-Reply-To: <367624.patch.6c707bfe4e24@nixpkgs.nixlore.dev>
References: <367624@nixpkgs.nixlore.dev> <367624.patch.6c707bfe4e24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367624#discussion_r1899083109
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperrogue/package.nix b/pkgs/by-name/hy/hyperrogue/package.nix
> @@ -76,16 +92,31 @@ stdenv.mkDerivation rec {
> [...]
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Roguelike game set in hyperbolic geometry";
>      homepage = "https://www.roguetemple.com/z/hyper/";
> -    description = "A roguelike game set in hyperbolic geometry";
> +    changelog = "https://github.com/zenorogue/hyperrogue/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/zenorogue/hyperrogue/releases/tag/v${finalAttrs.version}";
```
