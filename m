From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.avante-nvim: init at 2024-09-14
Date: Sun, 15 Sep 2024 12:55:21 +0000
Message-ID: <341927.rc1760042050@nixpkgs.nixlore.dev>
In-Reply-To: <341927.patch.9cbf4aac144b@nixpkgs.nixlore.dev>
References: <341927@nixpkgs.nixlore.dev> <341927.patch.9cbf4aac144b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341927#discussion_r1760042050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -154,6 +155,66 @@
> [...]
> +        dressing-nvim
> +        nui-nvim
> +        plenary-nvim
> +      ];
> +
> +      postInstall = let
> +        extension = if stdenv.isDarwin then "dylib" else "so";
> +      in ''

We have stdenv.hostPlatform.extensions.sharedLibrary for that. I think there is another occurrence of this in the file. Could you update that as well?
