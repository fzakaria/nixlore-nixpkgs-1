From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.avante-nvim: 2024-10-18 -> 2024-11-04
Date: Sun, 03 Nov 2024 21:22:24 +0000
Message-ID: <353494.rc1827069182@nixpkgs.nixlore.dev>
In-Reply-To: <353494.patch.cc3c24dde358@nixpkgs.nixlore.dev>
References: <353494@nixpkgs.nixlore.dev> <353494.patch.cc3c24dde358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353494#discussion_r1827069182
X-GitHub-Login: GaetanLepage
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

You can probably get rid of this now as the darwin refactor has landed in `master`.
