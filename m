From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Sun, 15 Sep 2024 22:13:36 +0000
Message-ID: <339921.rc1760359481@nixpkgs.nixlore.dev>
In-Reply-To: <339921.patch.2f227e4ff5f7@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev> <339921.patch.2f227e4ff5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#discussion_r1760359481
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  version = "2024-09-15";
> +
> +  src = fetchFromGitHub {
> +    owner = "yetone";
> +    repo = "avante.nvim";
> +    rev = "f9520c4fdfed08e9cc609d6cd319b358e4ea33a5";
> +    hash = "sha256-8zTDGPnhNI2rQA0uJc8gQRj4JCyg+IkO/D3oHYy4f9U=";
> +  };

I would recommend to follow the same approach as in #341927 and use the upstream releases (0.0.2 currently).
Then, you will be able to add `passthru.updateScript = nix-update-script { };` which should make our lives easier.
