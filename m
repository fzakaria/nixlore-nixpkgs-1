From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] twitch-hls-client: init at 1.3.13
Date: Tue, 17 Dec 2024 16:05:19 +0000
Message-ID: <365656.rc1888800628@nixpkgs.nixlore.dev>
In-Reply-To: <365656.patch.ca27d0ff2802@nixpkgs.nixlore.dev>
References: <365656@nixpkgs.nixlore.dev> <365656.patch.ca27d0ff2802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365656#discussion_r1888800628
X-GitHub-Login: jackyliu16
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

There is a issue that package maintainer's doesn't think this package should be support in Darwin. I'm not sure if this operation is correct.

https://github.com/2bc4/twitch-hls-client/blob/4d1b6fe71d18f7c7dbceea04a99c98db16cd0d0b/nix/default.nix#L48

And by the ways, consider that the package maintainer is already packing itself, should this still be contains in nixpkgs?  @wrvsrx
