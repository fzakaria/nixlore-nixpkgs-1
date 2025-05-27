From: "vinylen" <vinylen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-k8s-crd: init at 2025-05-26
Date: Tue, 27 May 2025 08:03:23 +0000
Message-ID: <411314.rc2108501870@nixpkgs.nixlore.dev>
In-Reply-To: <411314.rc2108396134@nixpkgs.nixlore.dev>
References: <411314@nixpkgs.nixlore.dev> <411314.rc2108396134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411314#discussion_r2108501870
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

I just tried running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` again without having plenary as a dependency in the override and i got a build error:

```
vimplugin-nvim-k8s-crd> Error detected while processing pre-vimrc command line:
vimplugin-nvim-k8s-crd> E5108: Error executing lua ...plugin-nvim-k8s-crd-2025-05-26/lua/nvim-k8s-crd/init.lua:1: module 'plenary.job' not found:
vimplugin-nvim-k8s-crd> 	no field package.preload['plenary.job']
vimplugin-nvim-k8s-crd> 	no file './plenary/job.lua'
vimplugin-nvim-k8s-crd> 	no file '/nix/store/yahbbsr8ra3gmahv7zzgzvl0c9wh2c0j-luajit-2.1.1741730670/share/luajit-2.1/plenary/job.lua'
vimplugin-nvim-k8s-crd> 	no file '/usr/local/share/lua/5.1/plenary/job.lua'
vimplugin-nvim-k8s-crd> 	no file '/usr/local/share/lua/5.1/plenary/job/init.lua'
vimplugin-nvim-k8s-crd> 	no file '/nix/store/yahbbsr8ra3gmahv7zzgzvl0c9wh2c0j-luajit-2.1.1741730670/share/lua/5.1/plenary/job.lua'
vimplugin-nvim-k8s-crd> 	no file '/nix/store/yahbbsr8ra3gmahv7zzgzvl0c9wh2c0j-luajit-2.1.1741730670/share/lua/5.1/plenary/job/init.lua'
vimplugin-nvim-k8s-crd> 	no file './plenary/job.so'
vimplugin-nvim-k8s-crd> 	no file '/usr/local/lib/lua/5.1/plenary/job.so'
vimplugin-nvim-k8s-crd> 	no file '/nix/store/yahbbsr8ra3gmahv7zzgzvl0c9wh2c0j-luajit-2.1.1741730670/lib/lua/5.1/plenary/job.so'
vimplugin-nvim-k8s-crd> 	no file '/usr/local/lib/lua/5.1/loadall.so'
vimplugin-nvim-k8s-crd> 	no file './plenary.so'
vimplugin-nvim-k8s-crd> 	no file '/usr/local/lib/lua/5.1/plenary.so'
vimplugin-nvim-k8s-crd> 	no file '/nix/store/yahbbsr8ra3gmahv7zzgzvl0c9wh2c0j-luajit-2.1.1741730670/lib/lua/5.1/plenary.so'
vimplugin-nvim-k8s-crd> 	no file '/usr/local/lib/lua/5.1/loadall.so'
vimplugin-nvim-k8s-crd> stack traceback:
vimplugin-nvim-k8s-crd> 	[C]: in function 'require'
vimplugin-nvim-k8s-crd> 	...plugin-nvim-k8s-crd-2025-05-26/lua/nvim-k8s-crd/init.lua:1: in main chunk
vimplugin-nvim-k8s-crd> 	[C]: in function 'require'
vimplugin-nvim-k8s-crd> 	[string ":lua"]:1: in main chunk
vimplugin-nvim-k8s-crd> Entering Ex mode.  Type "visual" to go to Normal mode.
vimplugin-nvim-k8s-crd> :Failed to require module: nvim-k8s-crd
vimplugin-nvim-k8s-crd> 
vimplugin-nvim-k8s-crd> ======================================================
vimplugin-nvim-k8s-crd> No successful require checks.
vimplugin-nvim-k8s-crd> 
vimplugin-nvim-k8s-crd> Require check failed for the following modules:
vimplugin-nvim-k8s-crd>   - nvim-k8s-crd
vimplugin-nvim-k8s-crd> 
vimplugin-nvim-k8s-crd> Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
vimplugin-nvim-k8s-crd> ======================================================
error: builder for '/nix/store/j977wdrc17lz6inwbr24sjg7l4qpvgs8-vimplugin-nvim-k8s-crd-2025-05-26.drv' failed with exit code 1;
       last 25 log lines:
       > 	no file '/nix/store/yahbbsr8ra3gmahv7zzgzvl0c9wh2c0j-luajit-2.1.1741730670/share/lua/5.1/plenary/job/init.lua'
       > 	no file './plenary/job.so'
       > 	no file '/usr/local/lib/lua/5.1/plenary/job.so'
       > 	no file '/nix/store/yahbbsr8ra3gmahv7zzgzvl0c9wh2c0j-luajit-2.1.1741730670/lib/lua/5.1/plenary/job.so'
       > 	no file '/usr/local/lib/lua/5.1/loadall.so'
       > 	no file './plenary.so'
       > 	no file '/usr/local/lib/lua/5.1/plenary.so'
       > 	no file '/nix/store/yahbbsr8ra3gmahv7zzgzvl0c9wh2c0j-luajit-2.1.1741730670/lib/lua/5.1/plenary.so'
       > 	no file '/usr/local/lib/lua/5.1/loadall.so'
       > stack traceback:
       > 	[C]: in function 'require'
       > 	...plugin-nvim-k8s-crd-2025-05-26/lua/nvim-k8s-crd/init.lua:1: in main chunk
       > 	[C]: in function 'require'
       > 	[string ":lua"]:1: in main chunk
       > Entering Ex mode.  Type "visual" to go to Normal mode.
       > :Failed to require module: nvim-k8s-crd
```
