From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atasm: 1.09 -> 1.23, move to an active fork
Date: Sun, 24 Mar 2024 23:07:39 +0000
Message-ID: <298386.rc1536932358@nixpkgs.nixlore.dev>
In-Reply-To: <298386.rc1536875682@nixpkgs.nixlore.dev>
References: <298386@nixpkgs.nixlore.dev> <298386.rc1536875682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298386#discussion_r1536932358
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/atasm/default.nix b/pkgs/development/compilers/atasm/default.nix
> @@ -1,19 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "CycoPH";
> +    repo = "atasm";
> +    rev = "V${version}";
> +    hash = "sha256-U1HNYTiXO6WZEQJl2icY0ZEVy82CsL1mKR7Xgj9OZ14=";
>    };
>  
> +  makefile = "Makefile";

But it should point to an existing file nonetheless - like  `src/Makefile`, not a mere non-file string.
This is strange...
