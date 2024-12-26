From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Thu, 26 Dec 2024 09:27:57 +0000
Message-ID: <323231.rc1897787393@nixpkgs.nixlore.dev>
In-Reply-To: <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r1897787393
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -1,50 +1,138 @@
> [...]
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];
>    };
> -})
> +}).overrideAttrs

any particular reason for this overrideAttrs? can put `passthru` in buildGoModule itself.

also maybe add `passthru.frontend = ui;` so people have the ability to override ui build from outside. eg. https://github.com/NixOS/nixpkgs/blob/d29066d0f3d557b3e21304cd803c3cab27c54c85/pkgs/by-name/op/opengist/package.nix#L79

and https://github.com/phanirithvij/system/blob/eca1177e783d5a513ee380892e3ac54dbafff63a/nixos/applications/opengist.nix#L74
