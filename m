From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geis: fix build
Date: Thu, 31 Oct 2024 09:36:14 +0000
Message-ID: <352096.rc1824151725@nixpkgs.nixlore.dev>
In-Reply-To: <352096.patch.98cf19e7ad6d@nixpkgs.nixlore.dev>
References: <352096@nixpkgs.nixlore.dev> <352096.patch.98cf19e7ad6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352096#discussion_r1824151725
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geis/package.nix b/pkgs/by-name/ge/geis/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    python3Packages.python
> +    xorgserver
> +  ];
> +
> +  prePatch = ''
> +    substituteInPlace python/geis/geis_v2.py --replace-fail \
> +      "ctypes.util.find_library(\"geis\")" "'$out/lib/libgeis.so'"
> +    substituteInPlace config.aux/py-compile \

This kind of systematic modification is best placed in a patch
