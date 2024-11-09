From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: hide more deprecated stuff if allowAliases is false
Date: Sat, 09 Nov 2024 16:09:10 +0000
Message-ID: <354709.rc1835442298@nixpkgs.nixlore.dev>
In-Reply-To: <354709.rc1835357956@nixpkgs.nixlore.dev>
References: <354709@nixpkgs.nixlore.dev> <354709.rc1835357956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354709#discussion_r1835442298
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -236,5 +237,6 @@ in
>    inherit normalizePlugins normalizedPluginsToVimPackage;
>  
>    inherit buildNeovimPlugin;
> +} // lib.optionalAttrs config.allowAliases {

I wrote a nix script which generates a JSON file with metadata about packages. These were some of the trace warnings that I got while running it.

https://gist.github.com/jopejoe1/6eba2d6f628e9897219ce64484434c14
