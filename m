From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mupdf: 1.23.6 -> 1.24.0
Date: Tue, 26 Mar 2024 01:35:09 +0000
Message-ID: <298783.rc1538475151@nixpkgs.nixlore.dev>
In-Reply-To: <298783.rc1538395937@nixpkgs.nixlore.dev>
References: <298783@nixpkgs.nixlore.dev> <298783.rc1538395937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298783#discussion_r1538475151
X-GitHub-Login: lilyinstarlight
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

Oh they still work without setting the `makeFlag`?

That's fine then, you can mark this as resolved if cross still works
