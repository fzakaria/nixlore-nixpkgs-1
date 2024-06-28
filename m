From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowsql: Add support for darwin platforms
Date: Fri, 28 Jun 2024 08:16:52 +0000
Message-ID: <320328.rc1658335401@nixpkgs.nixlore.dev>
In-Reply-To: <320328.patch.ab9278f2dfc5@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev> <320328.patch.ab9278f2dfc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328#discussion_r1658335401
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snowsql/darwin.nix b/pkgs/applications/misc/snowsql/darwin.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname,
> +}: let
> +  arch =
> +    if stdenv.isAarch64
> +    then "arm64"
> +    else "x86_64";
> +in
> +  stdenv.mkDerivation rec {

There is a preference to use `finalAttrs` rather than `rec`. Note that the newly opened parenthesis needs to be closed at the end of the package (see suggestion).
```suggestion
  stdenvNoCC.mkDerivation (finalAttrs: {
```
