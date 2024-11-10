From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno-cli: init at 1.34.2
Date: Sun, 10 Nov 2024 04:24:17 +0000
Message-ID: <354111.rc1835573491@nixpkgs.nixlore.dev>
In-Reply-To: <354111.rc1835328490@nixpkgs.nixlore.dev>
References: <354111@nixpkgs.nixlore.dev> <354111.rc1835328490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354111#discussion_r1835573491
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  buildInputs =
> +    [
> +      pango
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # fix for: https://github.com/NixOS/nixpkgs/issues/272156
> +      apple-sdk_11
> +    ];

I can confirm that `apple-idk_11` is indeed required here. It is needed to build a native extension for at least one node dependency. granted that may well be a dependency not even needed for the CLI executable (I'm not sure of it), but that sounds like it's an issue with the Bruno CLI build tooling being under-developed so far.
