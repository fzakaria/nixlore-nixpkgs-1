From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-watcher-window-wayland: 6108ad3df8e157965a43566fa35cdaf144b1c51b -> unstable-2024-10-08; switch to fetchCargoVendor
Date: Sun, 24 Nov 2024 09:15:45 +0000
Message-ID: <358396.rc1855401932@nixpkgs.nixlore.dev>
In-Reply-To: <358396.rc1855320729@nixpkgs.nixlore.dev>
References: <358396@nixpkgs.nixlore.dev> <358396.rc1855320729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358396#discussion_r1855401932
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aw-watcher-window-wayland/package.nix b/pkgs/by-name/aw/aw-watcher-window-wayland/package.nix
> @@ -4,40 +4,51 @@
> [...]
> -    openssl
> -  ];
> +  buildInputs =
> +    [
> +      openssl
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.Security

True, we should probably drop the darwin things; I wrote this in the assumption it might work on darwin, but i do not have a way to test.
The upstream dev has since confirmed on discord this is *not intended for darwin* so i will remove this part.
