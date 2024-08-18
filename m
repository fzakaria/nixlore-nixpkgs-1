From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Sun, 18 Aug 2024 01:18:41 +0000
Message-ID: <265771.rc1720868448@nixpkgs.nixlore.dev>
In-Reply-To: <265771.rc1720861897@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.rc1720861897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1720868448
X-GitHub-Login: nyabinary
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

Would this evaluate if I changed it to what your issue suggests? :P
EDIT: It doesn't we should probably just merge it and then change this to `machineGenerated`or whatever the name ends it up being in the next Dorion update/bump
Also, should I remove the other 'binaryByteCode' or just keep it? Also, [shelter](https://github.com/uwu/shelter) has two repos the one I grabbed from is [shelter-builds](https://github.com/uwu/shelter-builds), equivalent to what [upstream does](https://github.com/SpikeHD/Dorion/blob/7c55c5cf32c1c9f8235a63c2c60b0ae764b07843/package.json#L20) Shelter-builds is just builds that the devs build and redistribute themselves.
