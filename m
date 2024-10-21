From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Mon, 21 Oct 2024 23:25:17 +0000
Message-ID: <342365.rc1809653525@nixpkgs.nixlore.dev>
In-Reply-To: <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1809653525
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,320 @@
> [...]
> +    install -D desktop-template $out/share/applications/io.github.edo9300.EDOPro.desktop
> +  '';
> +in
> +symlinkJoin {
> +  name = "edopro-application-${deps.edopro-version}";
> +  version = deps.edopro-version;
> +  paths = [
> +    edopro

This causes `$out/bin/ygopro` to be linked, which is the unwrapped binary. I think it should be fine to just not add this to the `symlinkJoin`, since `edopro-script` handles the call to it?

```suggestion
```
