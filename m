From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abella: update url, refactor to finalAttrs style
Date: Sat, 03 Feb 2024 19:55:14 +0000
Message-ID: <286135.rc1477119598@nixpkgs.nixlore.dev>
In-Reply-To: <286135.patch.d6d8fd86dd7a@nixpkgs.nixlore.dev>
References: <286135@nixpkgs.nixlore.dev> <286135.patch.d6d8fd86dd7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286135#discussion_r1477119598
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/abella/default.nix b/pkgs/applications/science/logic/abella/default.nix
> @@ -1,11 +1,11 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "abella";
>    version = "2.0.8";
>  
>    src = fetchurl {
> -    url = "http://abella-prover.org/distributions/${pname}-${version}.tar.gz";
> +    url = "http://abella-prover.org/distributions/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

pname should not be used like this
```suggestion
    url = "http://abella-prover.org/distributions/abella-${finalAttrs.version}.tar.gz";
```
