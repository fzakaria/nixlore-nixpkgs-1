From: "EsAu79p" <EsAu79p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-watcher-window-wayland: 6108ad3df8e157965a43566fa35cdaf144b1c51b -> unstable-2024-10-08; switch to fetchCargoVendor
Date: Sun, 24 Nov 2024 08:47:34 +0000
Message-ID: <358396.rc1855397099@nixpkgs.nixlore.dev>
In-Reply-To: <358396.rc1855320729@nixpkgs.nixlore.dev>
References: <358396@nixpkgs.nixlore.dev> <358396.rc1855320729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358396#discussion_r1855397099
X-GitHub-Login: EsAu79p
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

We probably could, but this package is linux only, so I don't really see a need. 
It probably can't hurt either, but the package is not intended to run on macos.
