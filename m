From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.bilibili-api-python: 16.3.0 -> 17.1.2
Date: Wed, 19 Feb 2025 23:24:20 +0000
Message-ID: <382721.rc1962507400@nixpkgs.nixlore.dev>
In-Reply-To: <382721.patch.f99b1ff6299d@nixpkgs.nixlore.dev>
References: <382721@nixpkgs.nixlore.dev> <382721.patch.f99b1ff6299d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382721#discussion_r1962507400
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bilibili-api-python/default.nix b/pkgs/development/python-modules/bilibili-api-python/default.nix
> @@ -22,19 +23,18 @@
> [...]
>    };
>  
>    postPatch = ''
>      # The upstream uses requirements.txt, which overly strict version constraints.
> -    substituteInPlace requirements.txt \
> -      --replace-fail "~=" ">="
> +    sed -ie 's|~=.*||g' requirements.txt
>    '';

consider using `relaxPythonDeps = true;` instead
