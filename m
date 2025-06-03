From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vectorcode-nvim: init at 0.6.10
Date: Tue, 03 Jun 2025 10:07:19 +0000
Message-ID: <413395.rc2123353361@nixpkgs.nixlore.dev>
In-Reply-To: <413395.rc2122331832@nixpkgs.nixlore.dev>
References: <413395@nixpkgs.nixlore.dev> <413395.rc2122331832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413395#discussion_r2123353361
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    vectorcode
> +    vimPlugins.plenary-nvim
> +  ];
> +
> +  buildInputs = [ vectorcode ];
> +
> +  postPatch = ''
> +    cp -r ../lua .

As noted below

> Also had to change the `ln -s` back to `cp -r` due to
> 
> > ERROR: noBrokenSymlinks: the symlink /nix/store/zx3wfwd7d4nx636sqpjpd2ld1vn7brv4-vimplugin-vectorcode.nvim-0.6.10/lua points to a missing target: /nix/store/lua
