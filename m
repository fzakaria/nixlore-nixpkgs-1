From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.avante-nvim: 2024-10-18 -> 2024-11-04
Date: Sun, 03 Nov 2024 21:47:48 +0000
Message-ID: <353494.rc1827073683@nixpkgs.nixlore.dev>
In-Reply-To: <353494.rc1827069182@nixpkgs.nixlore.dev>
References: <353494@nixpkgs.nixlore.dev> <353494.rc1827069182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353494#discussion_r1827073683
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -163,14 +163,77 @@ in
> [...]
> +
> +        buildInputs =
> +          [
> +            openssl
> +          ]
> +          ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +            darwin.apple_sdk.frameworks.Security
> +          ];

Yeah, if we're going to touch all of the code for this plugin, could you remove this optional? It will automatically get all apple-sdk frameworks in the stdenv, now. I'm not familiar enough with their dependencies to know if it could benefit from a higher level SDK. But, I do see they are targeting macos-latest in their CI runner.
