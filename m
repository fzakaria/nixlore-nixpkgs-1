From: "aarnphm" <aarnphm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Sun, 08 Sep 2024 18:23:41 +0000
Message-ID: <339921.rc1749317951@nixpkgs.nixlore.dev>
In-Reply-To: <339921.patch.2f227e4ff5f7@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev> <339921.patch.2f227e4ff5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#discussion_r1749317951
X-GitHub-Login: aarnphm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +vimUtils.buildVimPlugin {
> +  pname = "avante.nvim";
> +  inherit version src meta;
> +
> +  # The plugin expects the dynamic libraries to be under build/
> +  postInstall = ''
> +    mkdir -p $out/build
> +    ln -s ${avante-lib}/*.so $out/build

instead of ln I think you can just copy instead.
