From: "podocarp" <podocarp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-unstable: add darwin specific tweaks
Date: Sun, 16 Mar 2025 02:23:56 +0000
Message-ID: <387525.rc1997462811@nixpkgs.nixlore.dev>
In-Reply-To: <387525.rc1983093484@nixpkgs.nixlore.dev>
References: <387525@nixpkgs.nixlore.dev> <387525.rc1983093484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387525#discussion_r1997462811
X-GitHub-Login: podocarp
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

Yep I get an error when either `|| true` or the whole `rm` line is removed:
```
error: patch failed: pkgs/by-name/op/openscad-unstable/package.nix:137
error: pkgs/by-name/op/openscad-unstable/package.nix: patch does not apply

```
