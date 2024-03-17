From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 13:16:36 +0000
Message-ID: <296581.rc1527506539@nixpkgs.nixlore.dev>
In-Reply-To: <296581.patch.748300bc7938@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.patch.748300bc7938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527506539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
> @@ -29,12 +30,19 @@ tcl.mkTclDerivation rec {
> [...]
>    postPatch = ''
>      sed -i "s,/bin/stty,$(type -p stty),g" configure.in
>    '';
>  
> +  # software doesn't work on clang16 yet...
> +  preConfigure = ''
> +    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -Wno-implicit-int -Wno-implicit-function-declaration"
> +  '';

```suggestion
  # software doesn't support clang16 yet...
  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int";
```
