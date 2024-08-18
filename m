From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Sun, 18 Aug 2024 02:59:38 +0000
Message-ID: <265771.rc1720880604@nixpkgs.nixlore.dev>
In-Reply-To: <265771.rc1720861897@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.rc1720861897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1720880604
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,163 @@
> [...]
> -    dpkg -X $curSrc .
> -  '';
> +  shelter = fetchurl {
> +    url = "https://raw.githubusercontent.com/uwu/shelter-builds/1bbbab09ccb98574292ba5b658732e13db7b31bd/shelter.js";
> +    hash = "sha256-MHb4IwmLmcwjE9LUDsUD3cU1B0LxGTDzpc0lvnWmMfY=";
> +    meta = {
> +      homepage = "https://github.com/uwu/shelter";
> +      sourceProvenance = [ lib.sourceTypes.binaryBytecode ];

> Would this evaluate if I changed it to what your issue suggests? 

Not yet :)
I am marking here because your issue is the first one affected by the suggestion I issued.

> Also, should I remove the other 'binaryByteCode' or just keep it? 

You can do this as you wish.
My suggestion would be add a commentary: 
`. . . binaryBytecode # actually, minified JS`

> Also, [shelter](https://github.com/uwu/shelter) has two repos the one I grabbed from

Being pedantic, the best course of action would be grab the real human-made source code and compile ourselves (or whatever is better - I guess the minified code is equivalent to original one).

But let's do this another day...
