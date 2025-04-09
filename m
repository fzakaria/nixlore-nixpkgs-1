From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: fix cross, reduce closure size
Date: Wed, 09 Apr 2025 00:42:42 +0000
Message-ID: <396787.rc2034223513@nixpkgs.nixlore.dev>
In-Reply-To: <396787.patch.a2882f7379a5@nixpkgs.nixlore.dev>
References: <396787@nixpkgs.nixlore.dev> <396787.patch.a2882f7379a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396787#discussion_r2034223513
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
> @@ -37,6 +40,13 @@ let
>        hash = "sha256-3JA7cW/xaEj/DxMHEypROwrKGo7EwUEcipRqALTvydw=";
>      };
>  
> +    # override auto-detection of cc, fixes cross
> +    postPatch = ''
> +      substituteInPlace src/ctypesgen/__main__.py \
> +        --replace-fail 'if args.cpp:' 'if True:' \

I'd rather have it as a patch, for readability primarily, but also because this replace rule may apply wider than we may hope.
