From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: inherit lua & node packages before overrides
Date: Mon, 17 Mar 2025 16:52:55 +0000
Message-ID: <390702.rc1999225965@nixpkgs.nixlore.dev>
In-Reply-To: <390702.patch.0ca1fc335095@nixpkgs.nixlore.dev>
References: <390702@nixpkgs.nixlore.dev> <390702.patch.0ca1fc335095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390702#discussion_r1999225965
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1281,6 +1281,7 @@ in
>      dependencies = [ self.plenary-nvim ];
>    };
>  
> +  # NOTE: this overrides a luaPackages-based plugin
>    gitsigns-nvim = super.gitsigns-nvim.overrideAttrs {

the main driver for using `buildNeovimPlugin` is to not have to add dependencies. Could this have been deleted instead ? same remark for the rest.
