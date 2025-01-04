From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] houdini: make houdini run again
Date: Sat, 04 Jan 2025 13:13:47 +0000
Message-ID: <370461.rc1903097558@nixpkgs.nixlore.dev>
In-Reply-To: <370461.patch.d5ab5f922e9a@nixpkgs.nixlore.dev>
References: <370461@nixpkgs.nixlore.dev> <370461.patch.d5ab5f922e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370461#discussion_r1903097558
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
> @@ -76,7 +77,8 @@ buildFHSEnv rec {
>        "houdini/sbin/sesinetd"
>      ];
>    in ''
> -    WRAPPER=$out/bin/houdini
> +    WRAPPER=$(readlink -f $out/bin/houdini)

this feels a bit cheaty on the first glance... 
we don't want to change `pname` to something like `houdini-wrapper` , similar to how it was before with the name-version ?
or maybe we can move the `$out/bin/houdini` into more appropriately named `$out/wrapper/houdini` ?
