From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.more-properties: cleanup & disable on python >= 3.13
Date: Sat, 22 Feb 2025 22:55:51 +0000
Message-ID: <384354.rc1966619318@nixpkgs.nixlore.dev>
In-Reply-To: <384354.patch.34f82153758d@nixpkgs.nixlore.dev>
References: <384354@nixpkgs.nixlore.dev> <384354.patch.34f82153758d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384354#discussion_r1966619318
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/more-properties/default.nix b/pkgs/development/python-modules/more-properties/default.nix
> @@ -1,37 +1,42 @@
> [...]
>      substituteInPlace setup.py \
> -      --replace "project_root = Path(__file__).parents[1]" "project_root = Path(__file__).parents[0]"
> +      --replace-fail "project_root = Path(__file__).parents[1]" "project_root = Path(__file__).parents[0]"
>  
>      # dataclasses is included in Python 3.7
>      substituteInPlace requirements.txt \
> -      --replace dataclasses ""
> +      --replace-fail dataclasses ""

Does `pythonRemoveDeps` work here?
