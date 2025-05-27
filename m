From: "vinylen" <vinylen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-k8s-crd: init at 2025-05-26
Date: Tue, 27 May 2025 07:43:10 +0000
Message-ID: <411314.rc2108447037@nixpkgs.nixlore.dev>
In-Reply-To: <411314.rc2108396134@nixpkgs.nixlore.dev>
References: <411314@nixpkgs.nixlore.dev> <411314.rc2108396134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411314#discussion_r2108447037
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -4083,4 +4083,11 @@ in
>          --replace-fail "'zoxide_executable', 'zoxide'" "'zoxide_executable', '${zoxide}/bin/zoxide'"
>      '';
>    };
> +
> +  nvim-k8s-crd = super.nvim-k8s-crd.overrideAttrs {
> +    dependencies = with self; [
> +      plenary-nvim

> question: plenary.nvim isn't listed as a dependency in the plugin's readme. Is it a dependency?

Good question, i ran into the issue when i ran `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. It complained about missing dependency `plenary`. I then added the dependency along with `nvim-lspconfig` and the nixpkgs-review command ran successfully.
