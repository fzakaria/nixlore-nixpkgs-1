From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: inherit lua & node packages before overrides
Date: Mon, 17 Mar 2025 17:10:55 +0000
Message-ID: <390702.rc1999264867@nixpkgs.nixlore.dev>
In-Reply-To: <390702.rc1999225965@nixpkgs.nixlore.dev>
References: <390702@nixpkgs.nixlore.dev> <390702.rc1999225965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390702#discussion_r1999264867
X-GitHub-Login: MattSturgeon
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

> It's also possible that the dependencies _are_ being propagated, but there is an issue in nixvim's combine-plugins impl

Looking at nixvim's impl, that may be the case. It looks like we explicitly flat-map plugins and their `dependencies` but don't consider things like `propagatedBuildInputs`.

https://github.com/nix-community/nixvim/blob/33097dcf776d1fad0ff3842096c4e3546312f251/modules/top-level/output.nix#L209-L215
