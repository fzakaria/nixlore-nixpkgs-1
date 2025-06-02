From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `with lib` usage affecting changelog version
Date: Mon, 02 Jun 2025 06:22:44 +0000
Message-ID: <412535.c2929001901@nixpkgs.nixlore.dev>
In-Reply-To: <412535@nixpkgs.nixlore.dev>
References: <412535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412535#issuecomment-2929001901
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like there is a small edge-case to account for:
> 
> ```diff
> --- a/pkgs/by-name/en/enum4linux-ng/package.nix
> +++ b/pkgs/by-name/en/enum4linux-ng/package.nix
> @@ -30,16 +30,16 @@ python3.pkgs.buildPythonApplication rec {
>    # It's only a script and not a Python module. Project has no tests
>    doCheck = false;
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Windows/Samba enumeration tool";
>      longDescription = ''
>        enum4linux-ng.py is a rewrite of Mark Lowe's enum4linux.pl, a tool for
> -      enumerating information from Windows and Samba systems.
> +      enumerating information from Windows and Samba lib.systems.
>      '';
>      homepage = "https://github.com/cddmp/enum4linux-ng";
>      changelog = "https://github.com/cddmp/enum4linux-ng/releases/tag/v${version}";
> -    license = with licenses; [ gpl3Plus ];
> -    maintainers = with maintainers; [ fab ];
> +    license = with lib.licenses; [ gpl3Plus ];
> +    maintainers = with lib.maintainers; [ fab ];
>      mainProgram = "enum4linux-ng";
>    };
>  }
> ```
> 
> In this file, there is a `longDescription` that was changed, from `systems` to `lib.systems`

This is fixed now.
