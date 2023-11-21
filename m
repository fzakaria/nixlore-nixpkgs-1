From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdeltachat: do not use __FILE__ as a path to headers location
Date: Tue, 21 Nov 2023 10:18:27 +0000
Message-ID: <268920.rc1400344734@nixpkgs.nixlore.dev>
In-Reply-To: <268920.patch.30bdf7a79ee5@nixpkgs.nixlore.dev>
References: <268920@nixpkgs.nixlore.dev> <268920.patch.30bdf7a79ee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268920#discussion_r1400344734
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
> @@ -70,6 +70,14 @@ in stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  # Sometimes -fmacro-prefix-map= can redirect __FILE__ to non-existent
> +  # paths. This breaks packages like `python3.pkgs.deltachat`. We embed
> +  # absolute path to headers by expanding `__FILE__`.
> +  postInstall = ''
> +    substituteInPlace $out/include/deltachat.h \
> +       --replace __FILE__ '"${placeholder "out"}/include/deltachat.h"'

```suggestion
      --replace __FILE__ '"${placeholder "out"}/include/deltachat.h"'
```
