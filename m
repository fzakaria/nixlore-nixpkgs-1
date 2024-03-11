From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.arrow: workaround to reduce future`arrow-cpp` mismatches and fix build for `darwin`
Date: Mon, 11 Mar 2024 17:12:47 +0000
Message-ID: <294933.rc1520113335@nixpkgs.nixlore.dev>
In-Reply-To: <294933.patch.470a49066c26@nixpkgs.nixlore.dev>
References: <294933@nixpkgs.nixlore.dev> <294933.patch.470a49066c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294933#discussion_r1520113335
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -968,6 +968,26 @@ let
> [...]
> +          hash = "sha256-TrDaUOwHG68V/BY8tIBYkx4AbxyGLI3vDhgP0H1TECE=";
> +        };
> +    });
> +    in old.arrow.overrideAttrs (attrs: {
> +      postPatch = ''
> +        patchShebangs configure
> +      '';
> +      nativeBuildInputs = attrs.nativeBuildInputs ++ [

```suggestion
      buildInputs = attrs.buildInputs ++ [
```
