From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-unstable: add darwin specific tweaks
Date: Thu, 06 Mar 2025 10:23:44 +0000
Message-ID: <387525.rc1983093484@nixpkgs.nixlore.dev>
In-Reply-To: <387525.patch.b82639a795bb@nixpkgs.nixlore.dev>
References: <387525@nixpkgs.nixlore.dev> <387525.patch.b82639a795bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387525#discussion_r1983093484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
> @@ -124,9 +125,20 @@ clangStdenv.mkDerivation rec {
> [...]
> -  doCheck = true;
> +  # tests rely on sysprof which is not available on darwin
> +  doCheck = !stdenv.hostPlatform.isDarwin;
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir $out/Applications
> +    mv $out/bin/*.app $out/Applications
> +    rmdir $out/bin || true

```suggestion
    rmdir $out/bin
```
Why should that fail?
