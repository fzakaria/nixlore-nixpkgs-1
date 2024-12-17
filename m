From: "cureforpain" <cureforpain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] twitch-hls-client: init at 1.3.13
Date: Tue, 17 Dec 2024 17:20:52 +0000
Message-ID: <365656.rc1888926055@nixpkgs.nixlore.dev>
In-Reply-To: <365656.rc1888800628@nixpkgs.nixlore.dev>
References: <365656@nixpkgs.nixlore.dev> <365656.rc1888800628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365656#discussion_r1888926055
X-GitHub-Login: cureforpain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twitch-hls-client/package.nix b/pkgs/by-name/tw/twitch-hls-client/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-ja2pFmJNFfNMaNlkgvfxCFYyuVup6CgIEhnbzyk/kro=";
> +  };
> +
> +  cargoHash = "sha256-XL/LSEhWZB7p9wgisKcGWDknEvNNFje5WLQazS1730o=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];

> And by the ways, consider that the package maintainer is already packing itself, should this still be contains in nixpkgs? @wrvsrx

Also, I don't think there are any analogues available that allow both watching and recording twitch from the CLI, so I can't see the reason for leaving this package outside of nixpkgs and thus depriving users of another useful tool.
