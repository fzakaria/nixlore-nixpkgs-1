From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 14:29:39 +0000
Message-ID: <355785.rc1843914781@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1841994520@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1841994520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1843914781
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/porn-vault.sh b/pkgs/by-name/po/porn-vault/porn-vault.sh

> In your case, it would look like this:
> 
> ```nix
> pkgs.writeShellApplication {
>   name = "porn-vault-setup";
> 
>   text = ''
>     cd "$(mktemp -d)"
>     for i in ${finalAttrs.finalPackage}/share/porn-vault/*; do
>       ln -s $i .
>     done
>     [[ -z "''${PV_CONFIG_FOLDER}" ]] || install -Dm111 ${lib.getExe izyy} $PV_CONFIG_FOLDER/izzy
>   '';
> }
> ```




> and
> 
> https://github.com/NixOS/nixpkgs/blob/dc460ec76cbff0e66e269457d7b728432263166c/pkgs/by-name/wi/winbox4/package.nix#L58

Welp, that gives me an infinite recursion encountered error.

Which makes sense since the wrapper needs the script but the script needs ${finalAttrs.finalPackage} which needs the wrapper. Apparently I can't just use $out in there tho...
