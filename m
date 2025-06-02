From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vectorcode-nvim: init at 0.6.10
Date: Mon, 02 Jun 2025 23:55:22 +0000
Message-ID: <413395.rc2122353049@nixpkgs.nixlore.dev>
In-Reply-To: <413395.rc2122349141@nixpkgs.nixlore.dev>
References: <413395@nixpkgs.nixlore.dev> <413395.rc2122349141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413395#discussion_r2122353049
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  postPatch = ''
> +    ln -s ../lua .
> +  '';
> +
> +  meta = {
> +    description = "Index and navigate your code repository using vectorcode";
> +    homepage = "https://github.com/Davidyz/VectorCode/blob/main/docs/neovim.md";
> +    inherit (vectorcode) changelog license;

Fixed.

Also had to change the `ln -s` back to `cp -r` due to 
> ERROR: noBrokenSymlinks: the symlink /nix/store/zx3wfwd7d4nx636sqpjpd2ld1vn7brv4-vimplugin-vectorcode.nvim-0.6.10/lua points to a missing target: /nix/store/lua
