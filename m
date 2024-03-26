From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mupdf: 1.23.6 -> 1.24.0
Date: Tue, 26 Mar 2024 00:46:54 +0000
Message-ID: <298783.rc1538450568@nixpkgs.nixlore.dev>
In-Reply-To: <298783.rc1538395937@nixpkgs.nixlore.dev>
References: <298783@nixpkgs.nixlore.dev> <298783.rc1538395937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298783#discussion_r1538450568
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -45,36 +44,23 @@
> [...]
> +    ./0002-Add-Darwin-deps.patch
> +    ./0003-Fix-cpp-build.patch
> +  ];
>  
>    postPatch = ''
> -    substituteInPlace Makerules --replace "(shell pkg-config" "(shell $PKG_CONFIG"
> +    substituteInPlace Makerules \
> +      --replace-fail "(shell pkg-config" "(shell $PKG_CONFIG"

> I forget, but is it needed for cross to build, though?

Yes, you have to use `$PKG_CONFIG` for cross builds. I tested that they still work.
