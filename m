From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clever-tools: missing argument for autocomplete scripts
Date: Wed, 10 Jul 2024 11:56:17 +0000
Message-ID: <326039.rc1672135555@nixpkgs.nixlore.dev>
In-Reply-To: <326039.patch.99bdaf23c529@nixpkgs.nixlore.dev>
References: <326039@nixpkgs.nixlore.dev> <326039.patch.99bdaf23c529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326039#discussion_r1672135555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix
> @@ -25,10 +25,10 @@ buildNpmPackage rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  postInstall = ''
> +  postInstall = lib.optionalString (lib.stdenv.buildPlatform.canExecute lib.stdenv.hostPlatform) ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
