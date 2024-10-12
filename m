From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codecompanion.nvim: init at 2024-10-09
Date: Sat, 12 Oct 2024 20:57:35 +0000
Message-ID: <334011.rc1797775977@nixpkgs.nixlore.dev>
In-Reply-To: <334011.patch.e2b00fcccce4@nixpkgs.nixlore.dev>
References: <334011@nixpkgs.nixlore.dev> <334011.patch.e2b00fcccce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334011#discussion_r1797775977
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -478,6 +478,18 @@ in
> [...]
> +    dependencies = with self; [
> +      plenary-nvim
> +      nvim-treesitter
> +    ];
> +    postFixup = ''
> +      mkdir -p $target/binaries/${curl.version}
> +      ln -s ${curl}/bin/ $target/binaries/${curl.version}/curl
> +    '';

Can we add a `nvimRequire` check ?
