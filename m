From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: Fix packaging issues
Date: Fri, 28 Feb 2025 15:17:23 +0000
Message-ID: <385790.rc1975583026@nixpkgs.nixlore.dev>
In-Reply-To: <385790.patch.3c7045c28ab1@nixpkgs.nixlore.dev>
References: <385790@nixpkgs.nixlore.dev> <385790.patch.3c7045c28ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385790#discussion_r1975583026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
> @@ -123,27 +116,22 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    ${lib.optionalString withFluidSynth ''
> -      wrapProgram $out/bin/openttd \
> -        --add-flags -m \
> -        --add-flags extmidi:cmd=${playmidi}/bin/playmidi
> +      tar -xf ${openmsx}/*.tar -C $out/share/games/openttd/baseset
>      ''}
>    '';

```suggestion
    tar -xf ${openmsx}/*.tar -C $out/share/games/openttd/baseset
  '';
```
