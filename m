From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.hcs-utils: fix build
Date: Tue, 26 Nov 2024 20:50:20 +0000
Message-ID: <359237.rc1859207789@nixpkgs.nixlore.dev>
In-Reply-To: <359237.patch.186761aafae4@nixpkgs.nixlore.dev>
References: <359237@nixpkgs.nixlore.dev> <359237.patch.186761aafae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359237#discussion_r1859207789
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hcs-utils/default.nix b/pkgs/development/python-modules/hcs-utils/default.nix
> @@ -16,33 +18,34 @@ buildPythonPackage rec {
> [...]
>      description = "Library collecting some useful snippets";
>      homepage = "https://gitlab.com/hcs/hcs_utils";
> -    license = licenses.isc;
> -    maintainers = with maintainers; [ lovek323 ];
> -    platforms = platforms.unix;
> +    license = lib.licenses.isc;
> +    maintainers = with lib.maintainers; [ lovek323 ];
> +    platforms = lib.platforms.unix;

`setup.py` sets no [limitation](https://gitlab.com/hcs/hcs_utils#L47).
