From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.NotebookNavigator-nvim: init at 2024-05-23
Date: Wed, 23 Oct 2024 16:44:46 +0000
Message-ID: <350718.rc1813171833@nixpkgs.nixlore.dev>
In-Reply-To: <350718.rc1813143646@nixpkgs.nixlore.dev>
References: <350718@nixpkgs.nixlore.dev> <350718.rc1813143646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350718#discussion_r1813171833
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1527,6 +1527,14 @@ in
>      nvimRequireCheck = "null-ls";
>    };
>  
> +  NotebookNavigator-nvim = super.NotebookNavigator-nvim.overrideAttrs {
> +    dependencies = with self; [
> +      mini-comment
> +      hydra-nvim

I just checked and yes, the test still passes without any dependency. I'll remove them.
