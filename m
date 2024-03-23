From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.9.1 -> 0.10.1, ongoing cross fixes
Date: Sat, 23 Mar 2024 00:47:56 +0000
Message-ID: <297626.rc1536469929@nixpkgs.nixlore.dev>
In-Reply-To: <297626.patch.bbd4b0624689@nixpkgs.nixlore.dev>
References: <297626@nixpkgs.nixlore.dev> <297626.patch.bbd4b0624689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297626#discussion_r1536469929
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/oildev.nix b/pkgs/development/misc/resholve/oildev.nix
> @@ -58,59 +38,54 @@ rec {
> [...]
> -      substituteInPlace pyext/fastlex.c --replace '_gen/frontend' '../_gen/frontend'
> -      substituteInPlace core/main_loop.py --replace 'import fanos' '# import fanos'
> +      patchShebangs asdl build core doctools frontend pyext oil_lang ysh
>        rm cpp/stdlib.h # keep modules from finding the wrong stdlib?
>        # work around hard parse failure documented in oilshell/oil#1468
>        substituteInPlace osh/cmd_parse.py --replace 'elif self.c_id == Id.Op_LParen' 'elif False'
> -      # disable fragile libc tests
> -      substituteInPlace build/py.sh --replace "py-ext-test pyext/libc_test.py" "#py-ext-test pyext/libc_test.py"

Just tracking changes in oil/oildev.
