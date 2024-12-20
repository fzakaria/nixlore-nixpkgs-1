From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.cord-nvim: move to separate folder; vimPlugins.cord-nvim: 0-unstable-2024-09-26 -> 0-unstable-2024-12-17
Date: Fri, 20 Dec 2024 09:10:18 +0000
Message-ID: <366715.rc1893669701@nixpkgs.nixlore.dev>
In-Reply-To: <366715.patch.3f573a1b5d82@nixpkgs.nixlore.dev>
References: <366715@nixpkgs.nixlore.dev> <366715.patch.3f573a1b5d82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366715#discussion_r1893669701
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/cord-nvim/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    cargoHash = "sha256-unE600Uo8fXaFV0UWRhBenhQaXftDH7K+HyQ/9xo7JY=";
> +
> +    installPhase =
> +      let
> +        cargoTarget = stdenv.hostPlatform.rust.cargoShortTarget;
> +      in
> +      ''
> +        install -D target/${cargoTarget}/release/libcord.${extension} $out/lib/cord.${extension}

What about `runHook preInstall` & `postInstall`?
