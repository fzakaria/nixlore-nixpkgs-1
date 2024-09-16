From: "ttrei" <ttrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Mon, 16 Sep 2024 07:16:25 +0000
Message-ID: <339921.rc1760641673@nixpkgs.nixlore.dev>
In-Reply-To: <339921.rc1760359481@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev> <339921.rc1760359481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#discussion_r1760641673
X-GitHub-Login: ttrei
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

I don't like moving to upstream releases because
- 0.0.2 is broken (see comments above)
- I don't want to impose a release schedule on upstream
- Almost all other plugins specify a commit, not a release tag

Regarding the update script, i did some limited testing, it seemed to not update Cargo.lock. Maybe user error.
The only vim plugin that has updateScript is https://github.com/NixOS/nixpkgs/blob/f9e21602e2b6954ee32056c9525dc150babf5dc5/pkgs/applications/editors/vim/plugins/vim-clap/default.nix#L70
hmm, is it used just to more easily populate outputHashes?
