From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: inherit lua & node packages before overrides
Date: Mon, 17 Mar 2025 17:08:15 +0000
Message-ID: <390702.rc1999260702@nixpkgs.nixlore.dev>
In-Reply-To: <390702.rc1999225965@nixpkgs.nixlore.dev>
References: <390702@nixpkgs.nixlore.dev> <390702.rc1999225965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390702#discussion_r1999260702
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

Nixvim's update has been blocked for a while because these overrides were no longer being applied (they we're being silently shadowed by the luaPackages-based plugins). So at least currently, most of them are still needed.

I agree, ideally `buildNeovimPlugin` and/or `toVimPackage` would correctly propagate the underlying lua package's dependencies, however it seems like that isn't currently happening.

It's also possible that the dependencies _are_ being propagated, but there is an issue in nixvim's combine-plugins impl. IIRC we only saw errors when combine-pluigins was being used.

Either way, overrides shouldn't be silently ignored, and this PR fixes _that_.
