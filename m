From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: use makeScopeWithSplicing
Date: Sat, 11 Nov 2023 20:23:35 +0000
Message-ID: <265524.rc1390281277@nixpkgs.nixlore.dev>
In-Reply-To: <265524.patch.6e2e32556e01@nixpkgs.nixlore.dev>
References: <265524@nixpkgs.nixlore.dev> <265524.patch.6e2e32556e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265524#discussion_r1390281277
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
> @@ -45,4 +51,11 @@ in
>      qt6Support = true;
>      suffix = "qt6";
>    };
> -})))
> +
> +  } // lib.optionalAttrs pkgs.config.allowAliases {
> +    # Convert to a throw on 03-01-2023 and backport the change.

We did a similar thing with qt5 https://github.com/NixOS/nixpkgs/pull/245905
