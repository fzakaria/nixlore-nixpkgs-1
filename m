From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins.nvim-java: init at 2024-12-24
Date: Sun, 05 Jan 2025 09:27:13 +0000
Message-ID: <370865.rc1903230827@nixpkgs.nixlore.dev>
In-Reply-To: <370865.rc1903192571@nixpkgs.nixlore.dev>
References: <370865@nixpkgs.nixlore.dev> <370865.rc1903192571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370865#discussion_r1903230827
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2129,6 +2129,40 @@ in
> [...]
> +  nvim-java-dap = super.nvim-java-dap.overrideAttrs {
> +    dependencies = [ self.nvim-java-core ];
> +  };
> +
> +  nvim-java-refactor = super.nvim-java-refactor.overrideAttrs {
> +    dependencies = [ self.nvim-java-core ];
> +    nvimSkipModule = [
> +      # Requires some mysterious `java.utils.ui` module

So this would mean that `nvim-java-refactor` depends on `nvim-java`. This means that it's a cyclic dependency.
