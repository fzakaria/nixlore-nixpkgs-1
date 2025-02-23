From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archi: install icon and desktop file
Date: Sun, 23 Feb 2025 19:34:16 +0000
Message-ID: <383703.rc1966864620@nixpkgs.nixlore.dev>
In-Reply-To: <383703@nixpkgs.nixlore.dev>
References: <383703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383703#discussion_r1966864620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
> @@ -58,13 +61,31 @@ stdenv.mkDerivation rec {
> [...]
> +
> +        runHook postInstall
>        ''
>      else
>        ''
>          mkdir -p "$out/Applications"
>          mv Archi.app "$out/Applications/"
>        '';

```suggestion
        runHook postInstall
      ''
    else
      ''
        runHook preInstall

        mkdir -p "$out/Applications"
        mv Archi.app "$out/Applications/"

        runHook postInstall
      '';
```
Please also add preInstall a few lines above
