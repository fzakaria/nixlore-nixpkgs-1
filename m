From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve: 0.2-e4675e3 -> unstable-2024-04-08
Date: Wed, 31 Jul 2024 09:38:29 +0000
Message-ID: <331230.rc1698217860@nixpkgs.nixlore.dev>
In-Reply-To: <331230.patch.06880ef5872f@nixpkgs.nixlore.dev>
References: <331230@nixpkgs.nixlore.dev> <331230.patch.06880ef5872f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331230#discussion_r1698217860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-serve/default.nix b/pkgs/tools/package-management/nix-serve/default.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation {
>      install -Dm0755 nix-serve.psgi $out/libexec/nix-serve/nix-serve.psgi
>  
>      makeWrapper ${perl.withPackages(p: [ p.DBDSQLite p.Plack p.Starman nix.perl-bindings ])}/bin/starman $out/bin/nix-serve \
> -                --prefix PATH : "${lib.makeBinPath [ bzip2 nix ]}" \
> +                --prefix PATH : "${lib.makeBinPath [ bzip2 nixVersions.nix_2_3 ]}" \
>                  --add-flags $out/libexec/nix-serve/nix-serve.psgi

```suggestion
      --prefix PATH : "${lib.makeBinPath [ bzip2 nixVersions.nix_2_3 ]}" \
      --add-flags $out/libexec/nix-serve/nix-serve.psgi
```
