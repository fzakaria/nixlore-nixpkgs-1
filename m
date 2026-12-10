From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: add blender-nvim, nui-components-nvim and nvim-dap-repl-highlights
Date: Thu, 10 Dec 2026 20:07:05 +0000
Message-ID: <600468.rc4878477101@nixpkgs.nixlore.dev>
In-Reply-To: <600468.patch.8cfa0fb4d74e@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev> <600468.patch.8cfa0fb4d74e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468#discussion_r4878477101
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210200705._nG5LiTaQbZcx9681Hr2PM6c-bjfOjufmpIBZCydM_E@z>

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3351,6 +3351,15 @@ assertNoAdditions {
>      dependencies = [ self.nvim-dap ];
>    };
>  
> +  nvim-dap-repl-highlights = super.nvim-dap-repl-highlights.overrideAttrs (old: {
> +    buildPhase = ''

```suggestion
    dependencies = with self; [
      nvim-dap
      nvim-treesitter
    ];
    buildPhase = ''
```
